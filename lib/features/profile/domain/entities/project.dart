import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/domain/entities/team.dart';

class Project extends BaseProject {
  Project({
    required super.id,
    required super.title,
    super.description,
    super.link,
    required super.projectTags,
    required super.projectLikes,
    required super.hasLiked,
    required super.completed,
    required super.createdAt,
    required super.updatedAt,
    required super.projectDocuments,
    super.user,
    super.projectComments,
    required super.connectionStatus,
    super.team,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      link: json['link'] as String?,
      projectTags: (json['project_tags'] as List<dynamic>?)
              ?.map((tag) => tag['name'] as String)
              .toList() ??
          [],  // Provide an empty list if project_tags is null
      projectLikes: json['project_likes'] as int? ?? 0,  // Provide a default if project_likes is null
      hasLiked: json['has_liked'] as bool? ?? false,  // Provide a default if has_liked is null
      completed: json['completed'] as bool? ?? false,  // Default false if completed is null
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      projectDocuments: (json['project_documents'] as List<dynamic>?)
          ?.map((doc) => doc as Map<String, dynamic>)
          .toList() ??
          [],  // Provide an empty list if project_documents is null
      user: json['user'] as Map<String, dynamic>?,
      projectComments: json['project_comments'] as List<dynamic>?,
      connectionStatus: json['connections_status'] as String? ?? '',
      team: json['team'] != null ? Team.fromJson(json['team']) : null,
    );
  }

  // Add copyWith method to update properties
  Project copyWith({
    int? id,
    String? title,
    String? description,
    String? link,
    List<String>? projectTags,
    int? projectLikes,
    bool? hasLiked,
    bool? completed,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? user,
    List<dynamic>? projectComments,
    List<Map<String, dynamic>>? projectDocuments,
    String? connectionStatus,
    Team? team, // Team field
  }) {
    return Project(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      link: link ?? this.link,
      projectTags: projectTags ?? this.projectTags,
      projectLikes: projectLikes ?? this.projectLikes,
      hasLiked: hasLiked ?? this.hasLiked,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      user: user ?? this.user,
      projectComments: projectComments ?? this.projectComments,
      projectDocuments: projectDocuments ?? this.projectDocuments,
      connectionStatus: connectionStatus ?? this.connectionStatus,
      team: team ?? this.team,
    );
  }
}
