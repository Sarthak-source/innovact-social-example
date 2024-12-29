import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';

class AddPostApiService {
  final DioClient dioClient;

  AddPostApiService(this.dioClient);

  // Create a new post
  Future<Map<String, dynamic>> createPost(Map<String, dynamic> content) async {
    try {
      // Log the request being made
      log('Creating post with content: $content');
      log('API Endpoint: ${ApiEndpoints.post}');

      final response = await dioClient.post(
        ApiEndpoints.post,
        data: content,
      );

      // Log the raw response
      log('Response status code: ${response.statusCode}');
      log('Response data: ${response.data}');

      if (response.data is Map<String, dynamic>) {
        log('Response is a valid Map<String, dynamic>');
        return response.data as Map<String, dynamic>;
      } else {
        log('Unexpected response format: ${response.data.runtimeType}');
        throw Exception("Unexpected response format: expected a map.");
      }
    } catch (e, stackTrace) {
      // Log any errors that occur
      log('Error occurred in createPost: $e');
      log('Stack trace: $stackTrace');
      rethrow; // Re-throw the error to allow higher-level handling
    }
  }

  // Add a new team post
  Future<Map<String, dynamic>> createTeamPost(
      Map<String, dynamic> content) async {
    final response = await dioClient.post(
      ApiEndpoints.team,
      data: content,
    );
    log(response.data.toString());

    if (response.data is Map<String, dynamic>) {
      return response.data as Map<String, dynamic>;
    } else {
      throw Exception("Unexpected response format: expected a map.");
    }
  }

  Future<Map<String, dynamic>> createIdeasPost(
      Map<String, dynamic> content) async {
    final response = await dioClient.post(
      ApiEndpoints.idea,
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
      ApiEndpoints.thoughts,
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
