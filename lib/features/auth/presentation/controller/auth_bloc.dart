import 'dart:async';
import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/features/auth/presentation/controller/auth_event.dart';
import 'package:inovact/features/auth/presentation/controller/auth_state.dart';
import 'package:inovact/features/auth/presentation/widgets/verify_email_dialog.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final FlutterSecureStorage _storage =
      FlutterSecureStorage(); // Secure storage instance

  late final StreamSubscription<User?> _authStateSubscription;

  AuthBloc(this._auth, this._googleSignIn) : super(const AuthState()) {
    on<LoginWithEmail>(_handleLoginWithEmail);
    on<LoginWithGoogle>(_handleLoginWithGoogle);
    on<SendPasswordResetEmail>(_handlePasswordResetEmail);
    on<AuthStateChanged>(_handleAuthStateChanged);
    on<TogglePasswordVisibility>(_handleTogglePasswordVisibility);
    _initializeAuthStateListener();
  }

  void _initializeAuthStateListener() {
    _authStateSubscription = _auth.authStateChanges().listen((user) async {
      if (user != null) {
        try {
          final token = await user.getIdToken();
          log('token $token');
          await _storeUserToken(token.toString());
          add(AuthStateChanged(user));
        } catch (e) {
          log('Error fetching token: $e');
        }
      }
    });
  }

  _storeUserToken(String token) async {
    // Store the user token securely
    await _storage.write(key: 'user_token', value: token);
    log('User token stored securely');
  }

  @override
  Future<void> close() {
    _authStateSubscription.cancel();
    emailController.dispose();
    passwordController.dispose();
    return super.close();
  }

  void _handleTogglePasswordVisibility(
      TogglePasswordVisibility event, Emitter<AuthState> emit) {
    emit(state.copyWith(
        isPasswordVisible: !state.isPasswordVisible)); // Toggle visibility
  }

  Future<void> _handleLoginWithEmail(
    LoginWithEmail event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      authNavigationLogic(event);
      emit(state.copyWith(isLoading: false, user: userCredential.user));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: "Login failed: ${e.toString()}"));
    }
  }

  Future<void> _handleLoginWithGoogle(
      LoginWithGoogle event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isGoogleLoading: true, errorMessage: null));
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        emit(state.copyWith(isGoogleLoading: false));
        return;
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
          await _auth.signInWithCredential(credential);
      authNavigationLogicForGoogleSingUp(event);
      emit(state.copyWith(isGoogleLoading: false, user: userCredential.user));
    } catch (e) {
      emit(state.copyWith(
          isGoogleLoading: false,
          errorMessage: "Google sign-in failed: ${e.toString()}"));
    }
  }

  Future<void> _handlePasswordResetEmail(
      SendPasswordResetEmail event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      await _auth.sendPasswordResetEmail(email: event.email);
      emit(state.copyWith(isLoading: false));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false,
          errorMessage: "Password reset failed: ${e.toString()}"));
    }
  }

  Future<void> _handleAuthStateChanged(
      AuthStateChanged event, Emitter<AuthState> emit) async {
    emit(state.copyWith(user: event.user));
  }

  void authNavigationLogic(LoginWithEmail event) async {
    final currentUser = state.user;

    if (currentUser != null) {
      if (currentUser.emailVerified) {
        Navigator.pushReplacement(
          event.context,
          MaterialPageRoute(builder: (context) => const BottomBar()),
        );
        // try {
        //   final profileResponse =
        //       await event.context.read<ProfileCubit>().fetchUserProfile();

        //   log('Response Data fetchUserProfile: $profileResponse');

        //   if (profileResponse != null) {
        //     if (event.context.mounted) {
        //       final isProfileComplete = event.context
        //           .read<ProfileCubit>()
        //           .isProfileComplete(profileResponse);

        //       if (isProfileComplete) {
        //         Navigator.pushReplacement(
        //           event.context,
        //           MaterialPageRoute(builder: (context) => const BottomBar()),
        //         );
        //       } else {
        //         Navigator.pushReplacement(
        //           event.context,
        //           MaterialPageRoute(
        //               builder: (context) => const ProfileTypeScreen()),
        //         );
        //       }
        //     }
        //   } else {
        //     if (event.context.mounted) {
        //       showSnackbar('Failed to fetch user profile. Please try again.',
        //           event.context);
        //     }
        //   }
        // } catch (e) {
        //   log('Error fetching user profile: $e');
        //   if (event.context.mounted) {
        //     showSnackbar('Error fetching profile data: $e', event.context);
        //   }
        // }
      } else {
        showEmailVerificationDialog(event.context);
      }
    } else {
      await Navigator.pushReplacement(
        event.context,
        MaterialPageRoute(builder: (context) => const WelcomeScreen()),
      );
    }
  }

  void authNavigationLogicForGoogleSingUp(LoginWithGoogle event) async {
    final currentUser = state.user;

    if (currentUser != null) {
      Navigator.pushReplacement(
        event.context,
        MaterialPageRoute(builder: (context) => const BottomBar()),
      );

      // try {
      //   final profileResponse =
      //       await event.context.read<ProfileCubit>().fetchUserProfile();

      //   if (profileResponse != null) {
      //     if (event.context.mounted) {
      //       final isProfileComplete = event.context
      //           .read<ProfileCubit>()
      //           .isProfileComplete(profileResponse);

      //       if (isProfileComplete) {
      //         Navigator.pushReplacement(
      //           event.context,
      //           MaterialPageRoute(builder: (context) => const BottomBar()),
      //         );
      //       } else {
      //         Navigator.pushReplacement(
      //           event.context,
      //           MaterialPageRoute(
      //               builder: (context) => const ProfileTypeScreen()),
      //         );
      //       }
      //     } else {
      //       // Handle the case when profile data is null

      //       if (event.context.mounted) {
      //         showSnackbar('Failed to fetch user profile. Please try again.',
      //             event.context);
      //       }
      //     }
      //   }
      // } catch (e) {
      //   log('Error fetching user profile: $e');
      //   if (event.context.mounted) {
      //     showSnackbar('Error fetching profile data: $e', event.context);
      //   }
      // }
    }
  }
}
