import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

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

class AuthStateChanged extends AuthEvent {
  final User? user;

  AuthStateChanged(this.user);
}

class TogglePasswordVisibility extends AuthEvent {}
