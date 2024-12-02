import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/home/domain/entities/project.dart';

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
}
