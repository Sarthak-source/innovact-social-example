import 'package:dio/dio.dart';

abstract class UserProfileRepository {
  Future<Response> signUp(Map<String, dynamic> userData);
}
