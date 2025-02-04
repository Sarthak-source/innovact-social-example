import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';
import 'package:inovact/features/notifications/domain/entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<List<NotificationEntity>> getNotifications();
  Future<Project> fetchParticularProject(int id);
  Future<Ideas> fetchParticularIdea(int id);
  Future<Thoughts> fetchParticularThought(int id);
}