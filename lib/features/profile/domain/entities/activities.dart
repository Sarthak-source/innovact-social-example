import 'dart:developer';

class ActivityEntity {
  final String id;
  final int userId;
  final String direction;
  final ActivityDetails activity;
  final String entityTitle;
  final int points;
  final DateTime timestamp;

  ActivityEntity({
    required this.id,
    required this.userId,
    required this.direction,
    required this.activity,
    required this.entityTitle,
    required this.points,
    required this.timestamp,
  });

  factory ActivityEntity.fromJson(Map<String, dynamic> json) {
    log('EACH DATA ${json}');
    return ActivityEntity(
      id: json['id'],
      userId: json['userId'],
      direction: json['direction'],
      activity: ActivityDetails.fromJson(json['activity']),
      entityTitle: json['entityTitle'],
      points: json['points'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class ActivityDetails {
  final String identifier;
  final String title;

  ActivityDetails({
    required this.identifier,
    required this.title,
  });

  factory ActivityDetails.fromJson(Map<String, dynamic> json) {
    return ActivityDetails(
      identifier: json['identifier'],
      title: json['title'],
    );
  }
}