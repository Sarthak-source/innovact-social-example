import 'package:inovact/features/home/domain/entities/base.dart';

class Thoughts extends BaseProject {
  Thoughts({
    required super.id,
    //required super.title,
    super.description,
    //required super.projectTags,
    required super.projectLikes,
    required super.hasLiked,
    required super.completed,
    required super.createdAt,
    required super.updatedAt,
    super.user,
    super.projectComments,
  });

  factory Thoughts.fromJson(Map<String, dynamic> json) {
    return Thoughts(
      id: json['id'] as int,
      //title: json['title'] as String,
      description: json['thought'] as String?,
      // projectTags: (json['thought_tags'] as List<dynamic>?)!
      //     .map((tag) => tag['name'] as String)
      //     .toList(),
      projectLikes: json['thought_likes'] as int,
      hasLiked: json['has_liked'] == null
          ? false
          : json['has_liked'] as bool, // Default to false if null
      completed: json['completed'] == null
          ? false
          : json['completed'] as bool, // Default to false if null
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      user: json['user'] as Map<String, dynamic>?,
      projectComments: json['thought_comments'] as List<dynamic>?,
    );
  }
}
