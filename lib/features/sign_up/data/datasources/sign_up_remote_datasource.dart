import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/sign_up/data/models/sign_up_request_model.dart';

abstract class SignUpRemoteDataSource {
  Future<Response> signUp(Map<String, dynamic> userData);
  Future<UserCredential> signUpWithEmailPassword(UserModel userModel);
}


class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  final DioClient dioClient;
  final FirebaseAuth _firebaseAuth;

  SignUpRemoteDataSourceImpl(this.dioClient, this._firebaseAuth);

  @override
  Future<Response> signUp(Map<String, dynamic> userData) async {
    try {
      return await dioClient.post(
        ApiEndpoints.user,  // API endpoint for signing up
        data: userData,     // Sending the user data
      );
    } catch (e) {
      rethrow;  // Propagate the error
    }
  }

  @override
  Future<UserCredential> signUpWithEmailPassword(UserModel userModel) async {
    try {
      // Use FirebaseAuth to sign up the user with email and password
      return await _firebaseAuth.createUserWithEmailAndPassword(
        email: userModel.email,
        password: userModel.password,
      );
    } catch (e) {
      rethrow;  // Propagate the error
    }
  }
}