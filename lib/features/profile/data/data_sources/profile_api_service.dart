import 'dart:developer';

import 'package:get_storage/get_storage.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/profile/domain/entities/activities.dart';
import 'package:inovact/features/profile/domain/entities/idea.dart';
import 'package:inovact/features/profile/domain/entities/leader_board.dart';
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

  Future<List<LeaderBoardEntity>> fetchLeaderBoard() async {
    final response = await dioClient.get(ApiEndpoints.leaderboard);

    if (response.data['data']['leaderBoard'] is List) {
      return (response.data['data']['leaderBoard'] as List)
          .map((projectJson) => LeaderBoardEntity.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<List<ActivityEntity>> fetchActivity() async {
    final response = await dioClient.get(ApiEndpoints.activity);
    log('ACTIVITU DATA ${response.data.toString()}');
    if (response.data['data'] is List) {
      return (response.data['data'] as List)
          .map((projectJson) => ActivityEntity.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<void> deleteProject({required int projectId}) async {
    final response = await dioClient
        .delete(ApiEndpoints.deleteProject, data: {"id": projectId});

    if (response.statusCode == 204) {
      return;
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<void> deleteIdea({required ideaId}) async {
    final response =
        await dioClient.delete(ApiEndpoints.deleteIdea, data: {"id": ideaId});

    if (response.statusCode == 204) {
      return;
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<void> deleteThought({required thoughtId}) async {
    final response = await dioClient
        .delete(ApiEndpoints.deleteThought, data: {"thought_id": thoughtId});

    if (response.statusCode == 204) {
      return;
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

  Future<bool> deactivateAccount(String status, String cause) async {
    try {
      final payload = {"status": status, "cause": cause};

      final response = await dioClient.post(
        ApiEndpoints.userDeactivate,
        data: payload,
      );

      log('account deactivated successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error deactivating account: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }

  Future<bool> deleteAccount(String status, String cause) async {
    try {
      final payload = {"cause": 'cause'};

      final response = await dioClient.delete(
        ApiEndpoints.user,
        data: payload,
      );

      log('account deleted successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error deleting account: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }

  Future<bool> sendFeedback(String title, String body) async {
    try {
      final payload = {
        "userId": GetStorage().read("user_id"),
        "subject": title,
        "body": body
      };

      final response = await dioClient.post(
        ApiEndpoints.userFeedback,
        data: payload,
      );

      log('feedback sent successfully: ${response.data}');
      return true; // Indicate success
    } catch (e, stackTrace) {
      log('Error sending feedback: $e', stackTrace: stackTrace);
      return false; // Indicate failure
    }
  }
  // Future<List<String>> isConnected() async {
  //   try {

  //     final response = await dioClient.post(
  //       ApiEndpoints.userFeedback,
  //     );

  //     log('feedback sent successfully: ${response.data}');
  //     return true; // Indicate success
  //   } catch (e, stackTrace) {
  //     log('Error sending feedback: $e', stackTrace: stackTrace);
  //     return false; // Indicate failure
  //   }
  // }
}
