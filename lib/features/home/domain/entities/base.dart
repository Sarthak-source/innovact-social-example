
import 'dart:developer';

import 'package:inovact/features/home/domain/entities/team.dart';

class BaseProject {
  final int id;
  final String? title;
  final String? description;
  final String? link;
  final List<String>? projectTags;
  final int projectLikes;
  final bool hasLiked;
  final bool completed;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? user; // User field
  final List<dynamic>? projectComments; // Comments field
  final List<Map<String, dynamic>>? projectDocuments;
  final String connectionStatus;
  final Team? team; // Team field
  final String? status;

  BaseProject({
    required this.id,
    this.title,
    this.description,
    required this.connectionStatus,
    this.link,
    this.projectTags,
    required this.projectLikes,
    required this.hasLiked,
    required this.completed,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.projectComments,
    this.projectDocuments,
    this.team, // Initialize team field
    this.status,
  });

  factory BaseProject.fromJson(Map<String, dynamic> json) {
    log(':::::${json['status']}:::::');
    return BaseProject(
      id: json['id'] as int,
      title: json['title'] as String?,
      description: json['description'] as String?,
      connectionStatus: json['connections_status'] as String,
      link: json['link'] as String?,
      projectTags: (json['project_tags'] as List<dynamic>?)
          ?.map((tag) => tag['name'] as String)
          .toList(),
      projectLikes: json['project_likes'] as int,
      hasLiked: json['has_liked'] as bool,
      completed: json['completed'] as bool,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] as Map<String, dynamic>?,
      projectComments: json['project_comments'] as List<dynamic>?,
      projectDocuments: (json['project_documents'] as List<dynamic>?)
          ?.map((doc) => doc as Map<String, dynamic>)
          .toList(),
      team: json['team'] != null ? Team.fromJson(json['team']) : null,
      status: json['status']as String?,
    );
  }
}
