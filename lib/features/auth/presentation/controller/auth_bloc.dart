import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/features/sign_up/presentation/screens/profile_type.dart';

class AuthState {
  final bool isLoading;
  final bool isGoogleLoading;
  final bool isPasswordVisible; // Add this field
  final User? user;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.isGoogleLoading = false,
    this.isPasswordVisible = false, // Default to false
    this.user,
    this.errorMessage,
  });

  // Helper method to copy the current state with updated values
  AuthState copyWith({
    bool? isLoading,
    bool? isGoogleLoading,
    bool? isPasswordVisible, // Include this field in copyWith
    User? user,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isGoogleLoading: isGoogleLoading ?? this.isGoogleLoading,
      isPasswordVisible:
          isPasswordVisible ?? this.isPasswordVisible, // Update visibility
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}

abstract class AuthEvent {}

class LoginWithEmail extends AuthEvent {
  final String email;
  final String password;
  final BuildContext context;

  LoginWithEmail(this.email, this.password, this.context);
}

class LoginWithGoogle extends AuthEvent {
  final BuildContext context;
   LoginWithGoogle(this.context);
}

class SendPasswordResetEmail extends AuthEvent {
  final String email;

  SendPasswordResetEmail(this.email);
}

class _AuthStateChanged extends AuthEvent {
  final User? user;

  _AuthStateChanged(this.user);
}

class TogglePasswordVisibility extends AuthEvent {}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  AuthBloc(this._auth, this._googleSignIn) : super(const AuthState()) {
    on<LoginWithEmail>(_handleLoginWithEmail);
    on<LoginWithGoogle>(_handleLoginWithGoogle);
    on<SendPasswordResetEmail>(_handlePasswordResetEmail);
    on<_AuthStateChanged>(_handleAuthStateChanged);
    on<TogglePasswordVisibility>(_handleTogglePasswordVisibility);
    _auth.authStateChanges().listen((user) {
      add(_AuthStateChanged(user)); // Automatically update state
    });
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
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      emit(state.copyWith(isLoading: false, user: userCredential.user));
      authNavigationLogic(event);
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

      final userCredential = await _auth.signInWithCredential(credential);
      emit(state.copyWith(isGoogleLoading: false, user: userCredential.user));
      authNavigationLogicForGoogleSingUp(event);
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
      _AuthStateChanged event, Emitter<AuthState> emit) async {
    emit(state.copyWith(user: event.user));
  }

  void authNavigationLogic(LoginWithEmail event) {
    final currentUser = state.user;

    if (currentUser != null) {
      if (currentUser.emailVerified) {
        // If email is verified, navigate to HomeScreen
        Navigator.pushReplacement(
          event.context,
          MaterialPageRoute(builder: (context) => const BottomBar()),
        );
      } else {
        // If email is not verified, navigate to ProfileTypeScreen
        Navigator.pushReplacement(
          event.context,
          MaterialPageRoute(
              builder: (context) => ProfileTypeScreen(uid: currentUser.uid)),
        );
      }
    }
  }


  void authNavigationLogicForGoogleSingUp(LoginWithGoogle event) {
    final currentUser = state.user;

    if (currentUser != null) {
      if (currentUser.emailVerified) {
        // If email is verified, navigate to HomeScreen
        Navigator.pushReplacement(
          event.context,
          MaterialPageRoute(builder: (context) => const BottomBar()),
        );
      } else {
        // If email is not verified, navigate to ProfileTypeScreen
        Navigator.pushReplacement(
          event.context,
          MaterialPageRoute(
              builder: (context) => ProfileTypeScreen(uid: currentUser.uid)),
        );
      }
    }
  }
}
