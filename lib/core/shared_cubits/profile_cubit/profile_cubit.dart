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

  Future<void> fetchUserProfile() async {
    emit(ProfileState.loading());

    try {
      // Making the API request to fetch the user profile
      await dioClient.get(ApiEndpoints.user).then((onValue) {
        log('Response Data fetchUserProfile: ${onValue.data}');

        if (onValue.statusCode == 200 && onValue.data['success'] == true) {
          // If the user profile exists and the request is successful
          emit(ProfileState.loaded(onValue.data));
        } else {
          // If the user is not found or an error occurred
          emit(ProfileState.error(
              onValue.data['errorMessage'] ?? 'Unknown error occurred'));
        }
      });
    } on DioException catch (e) {
      // Handle Dio specific errors (e.g., network errors)
      emit(ProfileState.error(e.response?.data['errorMessage'] ?? e.message));
    } catch (e) {
      // Handle any other unexpected errors
      emit(ProfileState.error('An unexpected error occurred: $e'));
    }
  }

  void resetProfile() {
    emit(ProfileState.loading());
  }
}
