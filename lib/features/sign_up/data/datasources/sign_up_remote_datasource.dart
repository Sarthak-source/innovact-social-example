import 'dart:developer'; // For logging

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/sign_up/data/models/sign_up_request_model.dart';

abstract class SignUpRemoteDataSource {
  Future<Response> signUpOnInovact(Map<String, dynamic> userData);
  Future<UserCredential> signUpWithEmailPassword(UserModel userModel);
}

class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  final DioClient dioClient;
  final FirebaseAuth _firebaseAuth;

  SignUpRemoteDataSourceImpl(this.dioClient, this._firebaseAuth);

  @override
  Future<Response> signUpOnInovact(Map<String, dynamic> userData) async {
    try {
      log("Signing up user with data: $userData");  // Log user data
      Response response = await dioClient.post(
        ApiEndpoints.user,
        data: userData,
      );
      log("Sign up response: ${response.data}");  // Log the response
      return response;
    } catch (e) {
      log("Error during sign up: $e");  // Log any errors
      rethrow;  // Propagate the error
    }
  }

  @override
  Future<UserCredential> signUpWithEmailPassword(UserModel userModel) async {
    try {
      log("Signing up with email and password for user: ${userModel.email}");  // Log user details
      UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: userModel.email,
        password: userModel.password,
      );
      log("User signed up successfully: ${userCredential.user?.email}");  // Log the successful sign up
      return userCredential;
    } catch (e) {
      log("Error during Firebase sign up: $e");  // Log any Firebase sign-up errors
      rethrow;  // Propagate the error
    }
  }
}
