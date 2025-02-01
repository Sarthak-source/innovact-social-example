import 'dart:developer';
import 'dart:io';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';

class TeamsRemoteDataSource {
  final DioClient dioClient;

  TeamsRemoteDataSource(this.dioClient);

  // Fetch all teams
  Future<List<Team>> fetchTeams() async {
    final response = await dioClient.get(ApiEndpoints.team);
    log("team data ${response.data.toString()}");

    if (response.data is List) {
      return (response.data as List)
          .map((teamJson) => Team.fromJson(teamJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  // Fetch team members
  Future<List<Team>> fetchTeamMembers(int teamId) async {
    final response = await dioClient.get(ApiEndpoints.teamMember);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((memberJson) => Team.fromJson(memberJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<Team> fetchOneTeam(int teamId) async {
    final response = await dioClient.get(ApiEndpoints.getTeam(teamId));
    log(response.data.toString());

    // Check if the response data is a Map (representing a single team object).
    if (response.data is Map<String, dynamic>) {
      return Team.fromJson(response.data);
    } else {
      throw Exception("Unexpected response format: expected a JSON object.");
    }
  }

  // Fetch team messages
  Future<List<dynamic>> fetchTeamMessages(
      int teamId, String timeStamp, int limit) async {
    final response = await dioClient.get(
      ApiEndpoints.teamMessages(teamId, timeStamp, limit),
    );
    log(response.data.toString());

    if (response.data is List) {
      return response.data; // Assuming team messages are not strongly typed
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  // Add a new team
  Future<Team> addTeam(Map<String, dynamic> teamData) async {
    try {
      final response =
          await dioClient.post(ApiEndpoints.teamInvite, data: teamData);
      log(response.data.toString());

      if (response.statusCode == 201) {
        return Team.fromJson(response.data);
      } else {
        throw Exception('Failed to add new team: ${response.data}');
      }
    } catch (e) {
      throw Exception('Error adding team: $e');
    }
  }

  // Accept a team request
  Future<String> acceptTeamRequest() async {
    try {
      final response = await dioClient.post(ApiEndpoints.teamRequestAccept);
      if (response.statusCode == 200) {
        return 'success';
      } else {
        return 'failed';
      }
    } catch (e) {
      throw Exception('Error accepting team request: $e');
    }
  }

  // Reject a team request
  Future<String> rejectTeamRequest() async {
    try {
      final response = await dioClient.post(ApiEndpoints.teamRequestReject);
      if (response.statusCode == 200) {
        return 'success';
      } else {
        return 'failed';
      }
    } catch (e) {
      throw Exception('Error rejecting team request: $e');
    }
  }

  Future<void> uploadDocument(int teamId, File file) async {
    final response = await dioClient.uploadFile(
      ApiEndpoints.teamDocuments,
      file: file,
      fieldName: 'file',
      additionalData: {'team_id': teamId},
    );

    log("Upload document response: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('Failed to upload document: ${response.data}');
    }
  }

  Future<void> updateIdeaStatus(int ideaId, String status) async {
    log('IDEA ID $ideaId');
    final response = await dioClient
        .put(ApiEndpoints.idea, data: {"id": ideaId, "status": status});

    log("Idea status updated: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('Failed to update statust: ${response.data}');
    }
  }

  Future<void> updateProjectStatus(int projectId, String status) async {
    final response = await dioClient
        .put(ApiEndpoints.post, data: {"id": projectId, "status": status});

    log("Project status updated: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('Failed to update status: ${response.data}');
    }
  }

  Future<void> acceptJoinRequest(int requestId) async {
    final response =
        await dioClient.post(ApiEndpoints.teamRequestAccept, data: {
      "request_id": requestId,
    });

    log("request accepted: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('Failed to accept request: ${response.data}');
    }
  }

  Future<void> rejectJoinRequest(int requestId) async {
    final response = await dioClient.post(ApiEndpoints.teamInviteReject, data: {
      "request_id": requestId,
    });

    log("request reject: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('Failed to reject request: ${response.data}');
    }
  }

  Future<void> toggleAdmin(int teamId, int userId) async {
    log('USER TO MAKE ADMIN ID $userId');
    log('TEAM TO MAKE ADMIN ID $teamId');
    final response = await dioClient.post(ApiEndpoints.teamToggleAdmin,
        data: {"team_id": teamId, "user_id": userId});

    log("admin toggled: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('admin toggled: ${response.data}');
    }
  }

  Future<void> deleteMember(int teamId, int userId) async {
    final response = await dioClient.delete(ApiEndpoints.teamMember,
        data: {"team_id": teamId, "user_id": userId});

    log("member deleted: ${response.data}");

    if (response.statusCode != 200) {
      throw Exception('failed to delete member ${response.data}');
    }
  }

  Future<Map<String, dynamic>> downloadFile(int documentId) async {
    try {
      // Create the JSON payload with the documentId
      var jsonPayload = {
        "documentId": documentId,
      };

      // Make the POST request
      final response = await dioClient.post(
        ApiEndpoints.teamDownload, // Your API endpoint for downloading
        data: jsonPayload, // The JSON payload containing the documentId
      );

      // Check the response status code and handle accordingly

      // Return the response data in a Map if the status code is 200 (OK)
      return response
          .data; // This should contain the 'downloadUrl' or other necessary data
    } catch (e) {
      // Handle any errors that occur during the request
      throw Exception('Error downloading document: $e');
    }
  }
}
