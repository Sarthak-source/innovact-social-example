import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/core/notifications/notification_service.dart';

import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final DioClient dioClient;

  ProfileCubit(this.dioClient, {bool shouldInitialize = true})
      : super(ProfileState.loading()) {
    if (shouldInitialize) {
      initializeProfile();
    }
  }

  Future<void> initializeProfile() async {
    try {
      await fetchUserProfile();
    } catch (e) {
      log('Initialization failed. Retrying...');
      Future.delayed(Duration(seconds: 5), fetchUserProfile);
    }
  }

  Future<Map<String, dynamic>?> fetchUserProfile(
      {String? id, bool loadingNeeded = true}) async {
    if (loadingNeeded) {
      emit(ProfileState.loading());
    }
    try {
      late final Response response;
      if (id != null) {
        log('ID NOT NULL CONDITION SERVED ID IS $id');
        response = await dioClient.get('${ApiEndpoints.user}?id=$id');
      } else {
        response = await dioClient.get(ApiEndpoints.user);
      }

      if (id == null) {
        await NotificationService().setFCMToken();
        GetStorage().write("user_id", response.data["id"]);
      }
      log('Response Data fetchUserProfile: ${response.data}');

      //if (response is Map<String, dynamic>) {
      final profileData = response.data;

      if (profileData['success'] == true) {
        emit(ProfileState.loaded(profileData));
        log("updategdd  ${profileData.toString()}");
        return profileData;
      } else {
        emit(ProfileState.error(
          profileData['errorMessage']?.toString() ??
              'Unexpected error occurred',
        ));
        return null;
      }
      //}
      // else {
      //   throw Exception('Response is not a valid map');
      // }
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

  bool isProfileComplete(Map<String, dynamic> profileData) {
    final profileComplete = profileData['profile_complete'];
    return profileComplete ?? false;
  }

  void resetProfile() {
    emit(ProfileState.loaded(null));
    Future.delayed(Duration(milliseconds: 500), fetchUserProfile);
  }
}
