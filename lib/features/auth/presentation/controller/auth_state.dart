import 'package:firebase_auth/firebase_auth.dart';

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