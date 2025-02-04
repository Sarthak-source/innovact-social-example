import 'dart:developer';

import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';
import 'package:inovact/features/home/domain/repository_interfaces/home_repository.dart';
import 'package:inovact/features/notifications/data/data_sources/notification_remote_detasource.dart';
import 'package:inovact/features/notifications/domain/entities/notification_entity.dart';
import 'package:inovact/features/notifications/domain/repositories/notification_repository_interface.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDatasource remoteDataSource;

  NotificationRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    try {
      final connectResponse = await remoteDataSource.fetchNotifications();
      return connectResponse;
    } catch (e) {
      log(e.toString());
      throw Exception(e);
    }
  }

  @override
  Future<Ideas> fetchParticularIdea(int id) async {
    try {
      final connectResponse = await remoteDataSource.fetchParticularIdea(id);
      return connectResponse;
    } catch (e) {
      log(e.toString());
      throw Exception(e);
    }
  }

  @override
  Future<Project> fetchParticularProject(int id) async {
    try {
      final connectResponse = await remoteDataSource.fetchParticularProject(id);
      return connectResponse;
    } catch (e) {
      log(e.toString());
      throw Exception(e);
    }
  }

  @override
  Future<Thoughts> fetchParticularThought(int id) async {
    try {
      final connectResponse = await remoteDataSource.fetchParticularThought(id);
      return connectResponse;
    } catch (e) {
      log(e.toString());
      throw Exception(e);
    }
  }
}
