import 'package:inovact/features/home/domain/entities/base.dart';

class Thoughts extends BaseProject {
  Thoughts({
    required super.id,
    super.description,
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
      description: json['thought'] as String?,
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

  Thoughts copyWith({
    int? id,
    String? description,
    int? projectLikes,
    bool? hasLiked,
    bool? completed,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? user,
    List<dynamic>? projectComments,
  }) {
    return Thoughts(
      id: id ?? this.id,
      description: description ?? this.description,
      projectLikes: projectLikes ?? this.projectLikes,
      hasLiked: hasLiked ?? this.hasLiked,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      user: user ?? this.user,
      projectComments: projectComments ?? this.projectComments,
    );
  }
}
