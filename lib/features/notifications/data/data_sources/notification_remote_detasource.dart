import 'dart:developer';

import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';
import 'package:inovact/features/notifications/domain/entities/notification_entity.dart';

class NotificationRemoteDatasource {
  final DioClient dioClient;

  NotificationRemoteDatasource(this.dioClient);

  Future<List<NotificationEntity>> fetchNotifications() async {
    final response = await dioClient.get(ApiEndpoints.notifications);
    log('NOTIFICATION DATA ${response.data}');
    if (response.data["data"] is List) {
      return (response.data["data"] as List)
          .map((projectJson) => NotificationEntity.fromJson(projectJson))
          .toList();
    } else {
      throw Exception("Unexpected response format: expected a list.");
    }
  }

  
}
