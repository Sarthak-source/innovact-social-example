import 'package:dio/dio.dart';

abstract class SignUpRepository {
  Future<Response> signUp(Map<String, dynamic> userData);
}
