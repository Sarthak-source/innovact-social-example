import 'package:inovact/features/home/domain/entities/base.dart';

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
    );
  }
}
