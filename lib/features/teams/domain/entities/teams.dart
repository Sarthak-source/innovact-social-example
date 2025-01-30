class Team {
  final int id;
  final String name;
  final String description;
  final String avatar;
  final bool lookingForMembers;
  final bool lookingForMentors;
  final List<TeamRoleRequirement> teamRoleRequirements;
  final List<TeamInvitation> teamInvitations;
  final List<TeamRequest> teamRequests;
  final List<TeamMember> teamMembers;
  final List<TeamDocument> teamDocuments;
  final List<TeamProject> projects;
  final List<TeamIdea> ideas;
  final List<String> teamTags;
  final int adminId;

  Team({
    required this.id,
    required this.name,
    required this.description,
    required this.avatar,
    required this.lookingForMembers,
    required this.lookingForMentors,
    required this.teamRoleRequirements,
    required this.teamInvitations,
    required this.teamRequests,
    required this.teamMembers,
    required this.teamDocuments,
    required this.projects,
    required this.ideas,
    required this.teamTags,
    required this.adminId,
  });

  // fromJson method to map the response JSON to Dart object
  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      avatar: json['avatar'],
      lookingForMembers: json['looking_for_members'],
      lookingForMentors: json['looking_for_mentors'],
      teamRoleRequirements: (json['team_role_requirements'] as List)
          .map((item) => TeamRoleRequirement.fromJson(item))
          .toList(),
      teamInvitations: (json['team_invitations'] as List)
          .map((item) => TeamInvitation.fromJson(item))
          .toList(),
      teamRequests: (json['team_requests'] as List)
          .map((item) => TeamRequest.fromJson(item))
          .toList(),
      teamMembers: (json['team_members'] as List)
          .map((item) => TeamMember.fromJson(item))
          .toList(),
      teamDocuments: (json['team_documents'] as List)
          .map((item) => TeamDocument.fromJson(item))
          .toList(),
      projects: (json['projects'] as List)
          .map((item) => TeamProject.fromJson(item))
          .toList(),
      ideas: (json['ideas'] as List)
          .map((item) => TeamIdea.fromJson(item))
          .toList(),
      teamTags: List<String>.from(json['team_tags']),
      adminId: json['admin_id'],
    );
  }

  // toJson method to convert Dart object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'avatar': avatar,
      'looking_for_members': lookingForMembers,
      'looking_for_mentors': lookingForMentors,
      'team_role_requirements':
          teamRoleRequirements.map((item) => item.toJson()).toList(),
      'team_invitations': teamInvitations.map((item) => item.toJson()).toList(),
      'team_requests': teamRequests.map((item) => item.toJson()).toList(),
      'team_members': teamMembers.map((item) => item.toJson()).toList(),
      'team_documents': teamDocuments.map((item) => item.toJson()).toList(),
      'projects': projects.map((item) => item.toJson()).toList(),
      'ideas': ideas.map((item) => item.toJson()).toList(),
      'team_tags': teamTags,
      'admin_id': adminId,
    };
  }

  // copyWith method to create a new object with modified fields
  Team copyWith({
    int? id,
    String? name,
    String? description,
    String? avatar,
    bool? lookingForMembers,
    bool? lookingForMentors,
    List<TeamRoleRequirement>? teamRoleRequirements,
    List<TeamInvitation>? teamInvitations,
    List<TeamRequest>? teamRequests,
    List<TeamMember>? teamMembers,
    List<TeamDocument>? teamDocuments,
    List<TeamProject>? projects,
    List<TeamIdea>? ideas,
    List<String>? teamTags,
    int? adminId,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      avatar: avatar ?? this.avatar,
      lookingForMembers: lookingForMembers ?? this.lookingForMembers,
      lookingForMentors: lookingForMentors ?? this.lookingForMentors,
      teamRoleRequirements: teamRoleRequirements ?? this.teamRoleRequirements,
      teamInvitations: teamInvitations ?? this.teamInvitations,
      teamRequests: teamRequests ?? this.teamRequests,
      teamMembers: teamMembers ?? this.teamMembers,
      teamDocuments: teamDocuments ?? this.teamDocuments,
      projects: projects ?? this.projects,
      ideas: ideas ?? this.ideas,
      teamTags: teamTags ?? this.teamTags,
      adminId: adminId ?? this.adminId,
    );
  }
}

class TeamRoleRequirement {
  final int id;
  final String roleName;
  final List<String> teamSkillRequirements;

  TeamRoleRequirement({
    required this.id,
    required this.roleName,
    required this.teamSkillRequirements,
  });

  factory TeamRoleRequirement.fromJson(Map<String, dynamic> json) {
    return TeamRoleRequirement(
      id: json['id'],
      roleName: json['role_name'],
      teamSkillRequirements: List<String>.from(json['team_skill_requirements']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role_name': roleName,
      'team_skill_requirements': teamSkillRequirements,
    };
  }
}

class TeamInvitation {
  final int id;
  final User user;
  final DateTime requestedOn;
  final String requiredRole;

  TeamInvitation({
    required this.id,
    required this.user,
    required this.requestedOn,
    required this.requiredRole,
  });

  // fromJson method to map the response JSON to Dart object
  factory TeamInvitation.fromJson(Map<String, dynamic> json) {
    return TeamInvitation(
      id: json['id'],
      user: User.fromJson(json['user']),
      requestedOn: DateTime.parse(json['requested_on']),
      requiredRole: json['required_role'],
    );
  }

  // toJson method to convert Dart object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'requested_on': requestedOn.toIso8601String(),
      'required_role': requiredRole,
    };
  }
}

class TeamRequest {
  final int id;
  final User user;
  final DateTime requestedOn;
  final String requiredRole;

  TeamRequest({
    required this.id,
    required this.user,
    required this.requestedOn,
    required this.requiredRole,
  });

  // fromJson method to map the response JSON to Dart object
  factory TeamRequest.fromJson(Map<String, dynamic> json) {
    return TeamRequest(
      id: json['id'],
      user: User.fromJson(json['user']),
      requestedOn: DateTime.parse(json['requested_on']),
      requiredRole: json['required_role'],
    );
  }

  // toJson method to convert Dart object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user': user.toJson(),
      'requested_on': requestedOn.toIso8601String(),
      'required_role': requiredRole,
    };
  }
}

class TeamMember {
  final String joinedDate;
  final bool admin;
  final String role;
  final User user;

  TeamMember({
    required this.joinedDate,
    required this.admin,
    required this.role,
    required this.user,
  });

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return TeamMember(
      joinedDate: json['joined_date'],
      admin: json['admin'],
      role: json['role'] ?? '',
      user: User.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'joined_date': joinedDate,
      'admin': admin,
      'role': role,
      'user': user.toJson(),
    };
  }
}

class User {
  final int id;
  final String avatar;
  final String firstName;
  final String lastName;
  final String role;

  User({
    required this.id,
    required this.avatar,
    required this.firstName,
    required this.lastName,
    required this.role,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      avatar: json['avatar'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      role: json['role'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'avatar': avatar,
      'first_name': firstName,
      'last_name': lastName,
      'role': role,
    };
  }
}

class TeamDocument {
  final int? id;
  final String? name;
  final String? url;
  final String? uploadedAt;

  TeamDocument({
    this.id,
    this.name,
    this.url,
    this.uploadedAt,
  });

  // Copy with method
  TeamDocument copyWith({
    int? id,
    String? name,
    String? url,
    String? uploadedAt,
  }) {
    return TeamDocument(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      uploadedAt: uploadedAt ?? this.uploadedAt,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'uploaded_at': uploadedAt,
    };
  }

  // Factory method to create instance from JSON
  factory TeamDocument.fromJson(Map<String, dynamic> json) {
    return TeamDocument(
      id: json['id'] as int?,
      name: json['name'] as String?,
      url: json['url'] as String?,
      uploadedAt: json['uploaded_at'] as String?,
    );
  }

  @override
  String toString() {
    return 'DocumentModel(id: $id, name: $name, url: $url, uploadedAt: $uploadedAt)';
  }
}

class TeamProject {
  final int id;
  final String title;
  final String status;
  final String description;
  final List<Tag> tags;

  TeamProject({
    required this.id,
    required this.title,
    required this.status,
    required this.description,
    required this.tags,
  });

  // fromJson method to map the response JSON to Dart object
  factory TeamProject.fromJson(Map<String, dynamic> json) {
    return TeamProject(
      id: json['id'],
      title: json['title'],
      status: json['status'],
      description: json['description'],
      tags: (json['tags'] as List)
          .map((tagJson) => Tag.fromJson(tagJson))
          .toList(),
    );
  }

  // toJson method to convert Dart object back to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'status': status,
      'description': description,
      'tags': tags.map((tag) => tag.toJson()).toList(),
    };
  }
}

class Tag {
  final String name;

  Tag({required this.name});

  // fromJson method for Tag
  factory Tag.fromJson(Map<String, dynamic> json) {
    return Tag(name: json['name']);
  }

  // toJson method for Tag
  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}

class TeamIdea {
  final int id;
  final String title;
  final String status;
  final String description;
  final List<Tag> tags;  // Change from List<String> to List<Tag>

  TeamIdea({
    required this.id,
    required this.title,
    required this.status,
    required this.description,
    required this.tags,
  });

  factory TeamIdea.fromJson(Map<String, dynamic> json) {
    return TeamIdea(
      id: json['id'],
      title: json['title'],
      status: json['status'],
      description: json['description'],
      tags: (json['tags'] as List)
          .map((tagJson) => Tag.fromJson(tagJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'status': status,
      'description': description,
      'tags': tags.map((tag) => tag.toJson()).toList(),
    };
  }
}
