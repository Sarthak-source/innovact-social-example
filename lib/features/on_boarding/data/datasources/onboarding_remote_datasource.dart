import 'package:dio/dio.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';

abstract class UserProfileRemoteDataSource {
  Future<Response> updateUserProfile(Map<String, dynamic> userData);
}

class UserProfileRemoteDataSourceImpl implements UserProfileRemoteDataSource {
  final DioClient dioClient;

  UserProfileRemoteDataSourceImpl(this.dioClient);

  @override
  Future<Response> updateUserProfile(Map<String, dynamic> userData) async {
    try {
      return await dioClient.put(
        ApiEndpoints.user,
        data: userData,
      );
    } catch (e) {
      rethrow;
    }
  }
}
