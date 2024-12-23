import 'package:inovact/features/add_post/domain/entities/documents.dart';
import 'package:inovact/features/add_post/domain/entities/team_roles.dart';

class PostState {
  final int currentStep;
  final int numberOfSteps;
  final bool isPostSuccessful;
  final String title;
  final String description;
  final List<String> keywords;
  final String status;
  final String teamRole;
  final List<String> mentorSkills;
  final List<TeamRoles> teamRoleList;
  final List<String> teamSkills;
  final List<DocumentModel> imageUrl;
  final String? linkUrl;
  final bool isLinkFieldVisible;
  final String? type;
  final bool isCompleted; // New property
  final bool lookingForMembers; // New property
  final bool lookingForMentors; // New property
  final bool teamOnInovact; // New property
  final String? message;

  const PostState({
    this.message = '',
    this.isPostSuccessful = false,
    this.currentStep = 0,
    this.numberOfSteps = 2,
    this.title = '',
    this.description = '',
    this.keywords = const [],
    this.status = 'Just started',
    this.teamRole = '',
    this.mentorSkills = const [],
    this.teamRoleList = const [],
    this.teamSkills = const [],
    this.imageUrl = const [],
    this.linkUrl = '',
    this.isLinkFieldVisible = false,
    this.type = 'Project',
    this.isCompleted = false,
    this.lookingForMembers = false,
    this.lookingForMentors = false,
    this.teamOnInovact = false,
  });

  PostState copyWith(
      {int? currentStep,
      String? title,
      bool? isPostSuccessful,
      int? numberOfSteps,
      String? description,
      List<String>? keywords,
      String? status,
      String? teamRole,
      List<String>? mentorSkills,
      List<String>? teamSkills,
      List<DocumentModel>? imageUrl,
      List<TeamRoles>? teamRoleList,
      String? linkUrl,
      bool? isLinkFieldVisible,
      String? type,
      bool? isCompleted,
      bool? lookingForMembers,
      bool? lookingForMentors,
      bool? teamOnInovact,
      String? message}) {
    return PostState(
      isPostSuccessful: isPostSuccessful ?? this.isPostSuccessful,
      currentStep: currentStep ?? this.currentStep,
      numberOfSteps: numberOfSteps ?? this.numberOfSteps,
      title: title ?? this.title,
      message: message ?? this.message,
      description: description ?? this.description,
      keywords: keywords ?? this.keywords,
      status: status ?? this.status,
      teamRole: teamRole ?? this.teamRole,
      mentorSkills: mentorSkills ?? this.mentorSkills,
      teamSkills: teamSkills ?? this.teamSkills,
      teamRoleList: teamRoleList ?? this.teamRoleList,
      imageUrl: imageUrl ?? this.imageUrl,
      linkUrl: linkUrl ?? this.linkUrl,
      isLinkFieldVisible: isLinkFieldVisible ?? this.isLinkFieldVisible,
      type: type ?? this.type,
      isCompleted: isCompleted ?? this.isCompleted,
      lookingForMembers: lookingForMembers ?? this.lookingForMembers,
      lookingForMentors: lookingForMentors ?? this.lookingForMentors,
      teamOnInovact: teamOnInovact ?? this.teamOnInovact,
    );
  }

  Map<String, dynamic> toJsonForProject() {
    return {
      "completed": isCompleted,
      "description": description,
      "documents": imageUrl.map((doc) => doc.toJson()).toList(),
      "link": linkUrl ?? "",
      "looking_for_members": lookingForMembers,
      "looking_for_mentors": lookingForMentors,
      "mentions": [],
      "project_tags": keywords,
      "roles_required": teamRoleList.map((role) => role.toJson()).toList(),
      "team_role_requirements":
          teamRoleList.map((role) => role.toJson()).toList(),
      "status": status,
      "team_name": teamRole,
      "team_on_inovact": teamOnInovact,
      "team_id": 0,
      "title": title,
    };
  }

  Map<String, dynamic> toJsonForIdea() {
    return {
      "description": description,
      "documents": imageUrl.map((doc) => doc.toJson()).toList(),
      "looking_for_members": lookingForMembers,
      "looking_for_mentors": lookingForMentors,
      "team_on_inovact": teamOnInovact,
      "idea_tags": keywords,
      "roles_required": teamRoleList.map((role) => role.toJson()).toList(),
      "team_role_requirements":
          teamRoleList.map((role) => role.toJson()).toList(),
      "status": status,
      "team_id": 0,
      "link": linkUrl ?? "",
      "title": title,
    };
  }

  Map<String, dynamic> toJsonForThought() {
    return {
      "thought": description,
    };
  }
}
