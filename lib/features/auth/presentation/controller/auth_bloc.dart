
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthState {
  final bool isLoading;
  final bool isGoogleLoading;
  final User? user;
  final String? errorMessage;

  const AuthState({
    this.isLoading = false,
    this.isGoogleLoading = false,
    this.user,
    this.errorMessage,
  });

  // Helper method to copy the current state with updated values
  AuthState copyWith({
    bool? isLoading,
    bool? isGoogleLoading,
    User? user,
    String? errorMessage,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isGoogleLoading: isGoogleLoading ?? this.isGoogleLoading,
      user: user ?? this.user,
      errorMessage: errorMessage,
    );
  }
}

abstract class AuthEvent {}

class LoginWithEmail extends AuthEvent {
  final String email;
  final String password;

  LoginWithEmail(this.email, this.password);
}

class LoginWithGoogle extends AuthEvent {}

class SendPasswordResetEmail extends AuthEvent {
  final String email;

  SendPasswordResetEmail(this.email);
}


class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  AuthBloc(this._auth, this._googleSignIn) : super(const AuthState()) {
    on<LoginWithEmail>(_handleLoginWithEmail);
    on<LoginWithGoogle>(_handleLoginWithGoogle);
    on<SendPasswordResetEmail>(_handlePasswordResetEmail);
  }

  Future<void> _handleLoginWithEmail(
      LoginWithEmail event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );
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

      final userCredential = await _auth.signInWithCredential(credential);
      emit(state.copyWith(
        isGoogleLoading: false,
        user: userCredential.user,
      ));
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
          isLoading: false, errorMessage: "Password reset failed: ${e.toString()}"));
    }
  }
}
