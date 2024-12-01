import 'package:dio/dio.dart';

import '../../domain/repositories/sign_up_repository.dart';
import '../datasources/sign_up_remote_datasource.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final UserProfileRemoteDataSource remoteDataSource;

  UserProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Response> signUp(Map<String, dynamic> userData) {
    return remoteDataSource.updateUserProfile(userData);
  }
}
