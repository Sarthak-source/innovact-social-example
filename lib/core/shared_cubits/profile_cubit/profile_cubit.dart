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
    initializeProfile();
  }

  Future<void> initializeProfile() async {
    try {
      await fetchUserProfile();
    } catch (e) {
      log('Initialization failed. Retrying...');
      Future.delayed(Duration(seconds: 5), fetchUserProfile);
    }
  }

  Future<Map<String, dynamic>?> fetchUserProfile() async {
    //emit(ProfileState.loaded(null));
    emit(ProfileState.loading());
    try {
      final response = await dioClient.get(ApiEndpoints.user);
      log('Response Data fetchUserProfile: ${response.data}');

      if (response.data['success'] == true) {
        emit(ProfileState.loaded(response.data));
        return response.data;
      } else {
        emit(ProfileState.error(
          response.data['errorMessage']?.toString() ??
              'Unexpected error occurred',
        ));
        return null;
      }
    } on DioException catch (e) {
      log('DioException: ${e.response?.data ?? e.message}');
      emit(ProfileState.error(e.response?.data['errorMessage'] ?? e.message));
      return null;
    } catch (e, stackTrace) {
      log('Unexpected error: $e\n$stackTrace');
      emit(ProfileState.error('An unexpected error occurred: $e'));
      return null;
    }
  }

  void isProfileComplete(bool? setComplete) {
    //return emit?? profileData['profile_complete'];

    emit(ProfileState.isProfileComplete(
        setComplete ?? state.profileData!['profile_complete']));
  }

  void resetProfile() {
    emit(ProfileState.loading());
    Future.delayed(Duration(milliseconds: 500), fetchUserProfile); // Reload
  }
}
