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

  Future<bool> updateAboutMe(
      String bio, String website, String githubProfile) async {
    try {
      final payload = {
        'bio': bio, // Pass the correct bio
        'website': website, // Use the provided website URL
        'github_profile': githubProfile, // Use the provided GitHub profile URL
      };

      final response = await dioClient.put(
        ApiEndpoints.user, // Correct API endpoint
        data: payload,
      );

      log('Avatar updated successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error updating avatar: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }

  Future<bool> updateSkills(List<Map<String, dynamic>> userSkills) async {
    try {
      // Create the payload with the updated skills
      final payload = {
        'user_skills': userSkills, // A list of skill objects
      };

      // Make the PUT request to update the user's skills
      final response = await dioClient.put(
        ApiEndpoints
            .user, // Replace with the correct API endpoint for updating skills
        data: payload,
      );

      log('Skills updated successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error updating skills: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }

  Future<bool> updateInterests(List<Map<String, dynamic>> userSkills) async {
    try {
      // Create the payload with the updated skills
      final payload = {
        'user_interests': userSkills, // A list of skill objects
      };

      // Make the PUT request to update the user's skills
      final response = await dioClient.put(
        ApiEndpoints
            .user, // Replace with the correct API endpoint for updating skills
        data: payload,
      );

      log('Skills updated successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error updating skills: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }
}
