import 'package:dio/dio.dart';

import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_remote_datasource.dart';

class UserProfileRepositoryImpl implements UserProfileRepository {
  final UserProfileRemoteDataSource remoteDataSource;

  UserProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Response> signUp(Map<String, dynamic> userData) {
    return remoteDataSource.updateUserProfile(userData);
  }
}
