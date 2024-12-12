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
    required super.connectionStatus,
  });

  factory Thoughts.fromJson(Map<String, dynamic> json) {
    return Thoughts(
      id: json['id'] as int,
      description: json['thought'] as String?,
      projectLikes: json['thought_likes'] as int? ?? 0, // Default 0 if null
      hasLiked: json['has_liked'] as bool? ?? false, // Default false if null
      completed: json['completed'] as bool? ?? false, // Default false if null
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      user: json['user'] as Map<String, dynamic>?,
      projectComments: (json['thought_comments'] as List<dynamic>?)
              ?.map((comment) => comment as Map<String, dynamic>)
              .toList() ??
          [], // Provide an empty list if thought_comments is null
      connectionStatus: json['connections_status'] as String? ?? '', // Default empty string if null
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
    String? connectionStatus,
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
      connectionStatus: connectionStatus ?? this.connectionStatus,
    );
  }
}
