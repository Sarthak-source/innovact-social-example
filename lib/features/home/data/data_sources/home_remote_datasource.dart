import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';

class HomeRemoteDataSource {
  final DioClient dioClient;

  HomeRemoteDataSource(this.dioClient);

  Future<List<Project>> fetchProjects() async {
    final response = await dioClient.get(ApiEndpoints.post);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((projectJson) => Project.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }



  Future<Map<String, dynamic>> likeProjects(int projectId) async {
    final response = await dioClient.post(ApiEndpoints.postLike(projectId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<List<Thoughts>> fetchThought() async {
    final response = await dioClient.get(ApiEndpoints.thoughts);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((projectJson) => Thoughts.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<Map<String, dynamic>> likeThoughts(int thoughtId) async {
    final response = await dioClient.post(ApiEndpoints.thoughtLike(thoughtId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<List<Ideas>> fetchIdeas() async {
    final response = await dioClient.get(ApiEndpoints.idea);
    log(response.data.toString());

    if (response.data is List) {
      return (response.data as List)
          .map((projectJson) => Ideas.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<Map<String, dynamic>> likeIdeas(int ideaId) async {
    final response = await dioClient.post(ApiEndpoints.ideaLike(ideaId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<Map<String, dynamic>> addComments(
      String comment, int baseId, String type) async {
    log("postingcommnrts ${{
      "text": comment,
      "article_id": baseId,
      "article_type": type
    }.toString()}");
    final response = await dioClient.post(ApiEndpoints.comment,
        data: {"text": comment, "article_id": baseId, "article_type": type});
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  Future<Map<String, dynamic>> connect(int userId) async {
    final response =
        await dioClient.post(ApiEndpoints.connectionRequest(userId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<Map<String, dynamic>> removeConnect(int userId) async {
    final response =
        await dioClient.post(ApiEndpoints.connectionRemove(userId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<Map<String, dynamic>> withdrawConnect(int userId) async {
    final response =
        await dioClient.delete(ApiEndpoints.connectionRequest(userId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<Map<String, dynamic>> getTeam(int teamId) async {
    final response = await dioClient.get(ApiEndpoints.getTeam(teamId));
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<Map<String, dynamic>> joinTeam(
      int teamId, int roleRequirementId) async {
    final response = await dioClient.post(ApiEndpoints.request, data: {
      "team_id": teamId,
      "role_requirement_id": roleRequirementId,
    });
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<List<User>> getUsers() async {
    final response = await dioClient.get(ApiEndpoints.users);
    log("new world ${response.data.toString()}");

    if (response.data is List) {
      return (response.data as List)
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list of users.");
    }
  }
}
