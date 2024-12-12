import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final DioClient dioClient;

  ProfileCubit(this.dioClient) : super(ProfileState.loading()) {
    fetchUserProfile();
  }

  Future<Map<String, dynamic>?> fetchUserProfile() async {
    emit(ProfileState.loading());

    try {
      final response = await dioClient.get(ApiEndpoints.user);

      log('Response Data fetchUserProfile: ${response.data}');

      if (response.statusCode == 200 && response.data['success'] == true) {
        emit(ProfileState.loaded(response.data));
        return response.data; // Return the response data
      } else {
        emit(ProfileState.error(
            response.data['errorMessage'] ?? 'Unknown error occurred'));
        return null; // Return null on failure
      }
    } on DioException catch (e) {
      emit(ProfileState.error(e.response?.data['errorMessage'] ?? e.message));
      return null;
    } catch (e) {
      emit(ProfileState.error('An unexpected error occurred: $e'));
      return null;
    }
  }

  void resetProfile() {
    emit(ProfileState.loading());
  }
}
