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
    super.status,
  });

  factory Ideas.fromJson(Map<String, dynamic> json) {
    return Ideas(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      link: json['link'] as String?,
      projectTags: (json['idea_tags'] as List<dynamic>)
          .map((tag) => tag['name'] as String)
          .toList(),
      projectLikes: json['idea_likes'] as int,
      hasLiked: json['has_liked'] == null
          ? false
          : json['has_liked'] as bool, // Provide a default value if null
      completed: json['completed'] == null
          ? false
          : json['completed'] as bool, // Provide a default value if null
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] as Map<String, dynamic>?,
      projectComments: json['idea_comments'] as List<dynamic>?,
      connectionStatus: json['connections_status'] as String,
      team: json['team'] != null ? Team.fromJson(json['team']) : null,
      status: json['status'] as String?,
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
    Team? team, // Team field
    String? status,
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
      status: status ?? this.status,
    );
  }
}
