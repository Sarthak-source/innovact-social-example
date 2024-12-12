import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/domain/entities/team.dart';

class Ideas extends BaseProject {
  Ideas({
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
    super.user,
    super.projectComments,
    required super.connectionStatus,
    super.team,
  });

  factory Ideas.fromJson(Map<String, dynamic> json) {
    return Ideas(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      link: json['link'] as String?,
      projectTags: (json['idea_tags'] as List<dynamic>?)
              ?.map((tag) => tag['name'] as String)
              .toList() ??
          [], // Provide an empty list if idea_tags is null
      projectLikes: json['idea_likes'] as int? ?? 0, // Default 0 if null
      hasLiked: json['has_liked'] as bool? ?? false, // Default false if null
      completed: json['completed'] as bool? ?? false, // Default false if null
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user: json['user'] as Map<String, dynamic>?,
      projectComments: (json['idea_comments'] as List<dynamic>?)
              ?.map((comment) => comment as Map<String, dynamic>)
              .toList() ??
          [], // Provide an empty list if idea_comments is null
      connectionStatus: json['connections_status'] as String? ?? '',
      team: json['team'] != null ? Team.fromJson(json['team']) : null,
    );
  }

  Ideas copyWith({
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
    String? connectionStatus,
    Team? team,
  }) {
    return Ideas(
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
      connectionStatus: connectionStatus ?? this.connectionStatus,
      team: team ?? this.team,
    );
  }
}
