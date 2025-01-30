import 'package:inovact/features/notifications/domain/entities/actor_entity.dart';

class NotificationEntity {
  final int id;
  final int entityTypeId;
  final int entityId;
  final Actor actor;

  NotificationEntity({
    required this.id,
    required this.entityTypeId,
    required this.entityId,
    required this.actor,
  });

  // fromJson method
  factory NotificationEntity.fromJson(Map<String, dynamic> json) {
    return NotificationEntity(
      id: json['id'],
      entityTypeId: json['entity_type_id'],
      entityId: json['entity_id'],
      actor: json['actor']==null?Actor(id: 0, role: '', avatar: '', firstName: '', lastName: '') :Actor.fromJson(json['actor']),
    );
  }

}