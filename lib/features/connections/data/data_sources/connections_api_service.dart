import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/connections/domain/entities/connection.dart';
import 'package:inovact/features/connections/domain/entities/statastics.dart';

class ConnectionsRemoteDataSource {
  final DioClient dioClient;

  ConnectionsRemoteDataSource(this.dioClient);

  // Fetch all connections
  Future<List<Connection>> fetchConnections() async {
    final response = await dioClient.get(ApiEndpoints.connections);
    log("fetchConnections ${response.data.toString()}");

    if (response.data is List) {
      return (response.data as List)
          .map((connectionJson) => Connection.fromJson(connectionJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }


  Future<String> removeConnection(int userId) async {
    try {
      final response =
          await dioClient.post(ApiEndpoints.connectionRemove(userId));
      if (response.statusCode == 200) {
        return 'success'; // Return success if the request was successful
      } else {
        return 'failed'; // Return failed if something went wrong
      }
    } catch (e) {
      throw Exception('Error removing connection: $e'); // Handle exceptions
    }
  }


  Future<String> acceptConnection(int userId) async {
    try {
      final response =
          await dioClient.post(ApiEndpoints.connectionAccept(userId));
      if (response.statusCode == 200) {
        return 'success'; // Return success if the request was successful
      } else {
        return 'failed'; // Return failed if something went wrong
      }
    } catch (e) {
      throw Exception('Error removing connection: $e'); // Handle exceptions
    }
  }

  Future<ConnectionStatsDataModel> statsConnection() async {
    try {
      final response = await dioClient.get(ApiEndpoints.connectionStatistics);
      if (response.statusCode == 200) {
        log(response.data.toString());
        return ConnectionStatsDataModel.fromJson(response.data);
      } else {
        throw Exception(
            'Failed to load connection statistics'); // Throw meaningful error
      }
    } catch (e) {
      throw Exception(
          'Error fetching connection statistics: $e'); // Handle exceptions properly
    }
  }
}
