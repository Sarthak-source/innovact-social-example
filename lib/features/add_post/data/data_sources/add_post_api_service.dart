import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';

class AddPostApiService {
  final DioClient dioClient;

  AddPostApiService(this.dioClient);

  // Create a new post
  Future<Map<String, dynamic>> createPost(Map<String, dynamic> content) async {
    final response = await dioClient.post(
      ApiEndpoints.userPost,
      data: content,
    );
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  // Add a new team post
  Future<Map<String, dynamic>> createTeamPost(
      Map<String, dynamic> content) async {
    final response = await dioClient.post(
      ApiEndpoints.userTeam,
      data: content,
    );
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  // Add a new thought
  Future<Map<String, dynamic>> createThought(
      Map<String, dynamic> content) async {
    final response = await dioClient.post(
      ApiEndpoints.userThought,
      data: content,
    );
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }
}
