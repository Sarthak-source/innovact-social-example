import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/profile/domain/entities/idea.dart';
import 'package:inovact/features/profile/domain/entities/project.dart';
import 'package:inovact/features/profile/domain/entities/thoughts.dart';

class ProfileRemoteDataSource {
  final DioClient dioClient;

  ProfileRemoteDataSource(this.dioClient);

  Future<List<Project>> fetchProfileProjects() async {
    final response = await dioClient.get(ApiEndpoints.userPost);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((projectJson) => Project.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<List<Thoughts>> fetchProfileThought() async {
    final response = await dioClient.get(ApiEndpoints.userThought);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((projectJson) => Thoughts.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<List<Ideas>> fetchProfileIdeas() async {
    final response = await dioClient.get(ApiEndpoints.userIdea);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((projectJson) => Ideas.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<bool> updateAvatar(String avatarUrl) async {
    try {
      final payload = {
        "avatar": avatarUrl,
      };

      final response = await dioClient.put(
        ApiEndpoints.user,
        data: payload,
      );

      log('Avatar updated successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error updating avatar: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }
}
