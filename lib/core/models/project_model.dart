// import 'dart:convert';



// class Project {
//   final int? id;
//   final String? title;
//   final String? description;
//   final String? link;
//   final List<ProjectTag>? projectTags;
//   final int? projectLikes;
//   final bool? hasLiked;
//   final List<dynamic>? projectComments;
//   final List<dynamic>? projectMentions;
//   final List<ProjectDocument>? projectDocuments;
//   final String? status;
//   final int? teamId;
//   final bool? completed;
//   final String? createdAt;
//   final String? updatedAt;
//   final User? user;
//   final Team? team;
//   final String? connectionsStatus;

//   Project({
//     this.id,
//     this.title,
//     this.description,
//     this.link,
//     this.projectTags,
//     this.projectLikes,
//     this.hasLiked,
//     this.projectComments,
//     this.projectMentions,
//     this.projectDocuments,
//     this.status,
//     this.teamId,
//     this.completed,
//     this.createdAt,
//     this.updatedAt,
//     this.user,
//     this.team,
//     this.connectionsStatus,
//   });

//   factory Project.fromJson(Map<String, dynamic> json) {
//     return Project(
//       id: json['id'],
//       title: json['title'],
//       description: json['description'],
//       link: json['link'],
//       projectTags: (json['project_tags'] as List?)
//           ?.map((e) => ProjectTag.fromJson(e))
//           .toList(),
//       projectLikes: json['project_likes'],
//       hasLiked: json['has_liked'],
//       projectComments: json['project_comments'],
//       projectMentions: json['project_mentions'],
//       projectDocuments: (json['project_documents'] as List?)
//           ?.map((e) => ProjectDocument.fromJson(e))
//           .toList(),
//       status: json['status'],
//       teamId: json['team_id'],
//       completed: json['completed'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//       user: json['user'] != null ? User.fromJson(json['user']) : null,
//       team: json['team'] != null ? Team.fromJson(json['team']) : null,
//       connectionsStatus: json['connections_status'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'title': title,
//       'description': description,
//       'link': link,
//       'project_tags': projectTags?.map((e) => e.toJson()).toList(),
//       'project_likes': projectLikes,
//       'has_liked': hasLiked,
//       'project_comments': projectComments,
//       'project_mentions': projectMentions,
//       'project_documents': projectDocuments?.map((e) => e.toJson()).toList(),
//       'status': status,
//       'team_id': teamId,
//       'completed': completed,
//       'created_at': createdAt,
//       'updated_at': updatedAt,
//       'user': user?.toJson(),
//       'team': team?.toJson(),
//       'connections_status': connectionsStatus,
//     };
//   }
// }

// class ProjectTag {
//   final String? name;

//   ProjectTag({this.name});

//   factory ProjectTag.fromJson(Map<String, dynamic> json) {
//     return ProjectTag(name: json['name']);
//   }

//   Map<String, dynamic> toJson() {
//     return {'name': name};
//   }
// }

// class ProjectDocument {
//   final int? id;
//   final String? name;
//   final String? url;
//   final String? uploadedAt;

//   ProjectDocument({this.id, this.name, this.url, this.uploadedAt});

//   factory ProjectDocument.fromJson(Map<String, dynamic> json) {
//     return ProjectDocument(
//       id: json['id'],
//       name: json['name'],
//       url: json['url'],
//       uploadedAt: json['uploaded_at'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'url': url,
//       'uploaded_at': uploadedAt,
//     };
//   }
// }

// class User {
//   final int? id;
//   final String? avatar;
//   final String? firstName;
//   final String? lastName;
//   final String? role;

//   User({this.id, this.avatar, this.firstName, this.lastName, this.role});

//   factory User.fromJson(Map<String, dynamic> json) {
//     return User(
//       id: json['id'],
//       avatar: json['avatar'],
//       firstName: json['first_name'],
//       lastName: json['last_name'],
//       role: json['role'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'avatar': avatar,
//       'first_name': firstName,
//       'last_name': lastName,
//       'role': role,
//     };
//   }
// }

// class Team {
//   final int? id;
//   final String? name;
//   final String? avatar;
//   final bool? lookingForMentors;
//   final bool? lookingForMembers;
//   final List<TeamMember>? teamMembers;

//   Team({
//     this.id,
//     this.name,
//     this.avatar,
//     this.lookingForMentors,
//     this.lookingForMembers,
//     this.teamMembers,
//   });

//   factory Team.fromJson(Map<String, dynamic> json) {
//     return Team(
//       id: json['id'],
//       name: json['name'],
//       avatar: json['avatar'],
//       lookingForMentors: json['looking_for_mentors'],
//       lookingForMembers: json['looking_for_members'],
//       teamMembers: (json['team_members'] as List?)
//           ?.map((e) => TeamMember.fromJson(e))
//           .toList(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name,
//       'avatar': avatar,
//       'looking_for_mentors': lookingForMentors,
//       'looking_for_members': lookingForMembers,
//       'team_members': teamMembers?.map((e) => e.toJson()).toList(),
//     };
//   }
// }

// class TeamMember {
//   final User? user;

//   TeamMember({this.user});

//   factory TeamMember.fromJson(Map<String, dynamic> json) {
//     return TeamMember(user: json['user'] != null ? User.fromJson(json['user']) : null);
//   }

//   Map<String, dynamic> toJson() {
//     return {'user': user?.toJson()};
//   }
// }
