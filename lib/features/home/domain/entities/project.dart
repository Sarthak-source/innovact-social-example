class Project {
  final int id;
  final String title;
  final String? description;
  final String? link;
  final List<String> projectTags;
  final int projectLikes;
  final bool hasLiked;
  final bool completed;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Map<String, dynamic>>? projectDocuments;
  final Map<String, dynamic>? user; // User field
  final List<dynamic>? projectComments; // Comments field

  Project({
    required this.id,
    required this.title,
    this.description,
    this.link,
    required this.projectTags,
    required this.projectLikes,
    required this.hasLiked,
    required this.completed,
    required this.createdAt,
    required this.updatedAt,
    this.projectDocuments,
    this.user, // Added user
    this.projectComments, // Added comments
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      link: json['link'] as String?,
      projectTags: (json['project_tags'] as List<dynamic>)
          .map((tag) => tag['name'] as String)
          .toList(),
      projectLikes: json['project_likes'] as int,
      hasLiked: json['has_liked'] as bool,
      completed: json['completed'] as bool,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      projectDocuments: (json['project_documents'] as List<dynamic>?)
          ?.map((doc) => doc as Map<String, dynamic>)
          .toList(),
      user: json['user'] as Map<String, dynamic>?, // Mapping user field
      projectComments:
          json['project_comments'] as List<dynamic>?, // Mapping comments
    );
  }
}
