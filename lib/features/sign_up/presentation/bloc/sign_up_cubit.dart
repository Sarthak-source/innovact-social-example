import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
import 'package:inovact/features/sign_up/data/datasources/sign_up_remote_datasource.dart';
import 'package:inovact/features/sign_up/data/models/sign_up_request_model.dart';
import 'package:inovact/features/sign_up/presentation/bloc/sign_up_state.dart';

class CreateAccountCubit extends Cubit<CreateAccountState> {
  final SignUpRemoteDataSource signUpRemoteDataSource;

  CreateAccountCubit({required this.signUpRemoteDataSource})
      : super(CreateAccountState());

  bool _isEmailValid(String email) {
    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(email);
  }

  bool _isPasswordValid(String password) {
    return password.length >= 6;
  }

  bool _isPasswordMatching(String password, String confirmPassword) {
    return password == confirmPassword;
  }

  Future<void> createAccount(BuildContext context, String email,
      String password, String confirmPassword) async {
    if (!_isEmailValid(email)) {
      emit(state.copyWith(isLoading: false));
      showSnackbar("Please enter a valid email address", context);
      return;
    }

    if (!_isPasswordValid(password)) {
      emit(state.copyWith(isLoading: false));
      showSnackbar("Password must be at least 6 characters long", context);
      return;
    }

    if (!_isPasswordMatching(password, confirmPassword)) {
      emit(state.copyWith(isLoading: false));
      showSnackbar("Passwords do not match", context);
      return;
    }

    emit(state.copyWith(isLoading: true));

    try {
      UserCredential userCredential = await signUpRemoteDataSource
          .signUpWithEmailPassword(UserModel(email: email, password: password));

      log(userCredential.toString());

      Response<dynamic> apiResponse =
          await signUpRemoteDataSource.signUpOnInovact({'email_id': email});

      if (apiResponse.data['success']) {
        if (!context.mounted) return;
        showSnackbar("Sign up completed, Please login to proceed", context);
      } else {
        if (!context.mounted) return;
        showSnackbar("Sign up completed", context);
      }

      FirebaseAuth.instance.currentUser?.sendEmailVerification();

if (!context.mounted) return;
      showSnackbar(
          "A verification email has been sent. Please verify your email and log in.",
          context);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginView()),
      );

      emit(state.copyWith(isLoading: false, isAccountCreated: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      if (!context.mounted) return;

      showSnackbar("Signup Failed: $e", context);
    }
  }
}
