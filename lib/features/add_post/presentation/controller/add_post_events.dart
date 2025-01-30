import 'package:inovact/features/add_post/domain/entities/documents.dart';
import 'package:inovact/features/add_post/domain/entities/team_roles.dart';
import 'package:inovact/features/profile/domain/entities/project.dart';

abstract class PostEvent {
  List<Object> get props => [];
}

class UpdateStepEvent extends PostEvent {
  final int currentStep;

  UpdateStepEvent(this.currentStep);

  @override
  List<Object> get props => [currentStep];
}

class ToggleEditEvent extends PostEvent {
  final int teamRoleId; // Identify the specific role to toggle

  ToggleEditEvent(this.teamRoleId);
}

class EditProjectEvent extends PostEvent {
  final Project data;

  EditProjectEvent({required this.data});
}

class TeamSkillEditEvent extends PostEvent {
  final int teamRoleId; // Identify the specific role
  final List<String> teamSkills;

  TeamSkillEditEvent(this.teamRoleId, this.teamSkills);

  @override
  List<Object> get props => [teamRoleId, teamSkills];
}

class TeamTitleEditEvent extends PostEvent {
  final int teamRoleId; // Identify the specific role
  final String teamTitle;

  TeamTitleEditEvent(this.teamRoleId, this.teamTitle);

  @override
  List<Object> get props => [teamRoleId, teamTitle];
}

class UpdateNumberOfStepEvent extends PostEvent {
  final int numberOfSteps;

  UpdateNumberOfStepEvent(this.numberOfSteps);

  @override
  List<Object> get props => [numberOfSteps];
}

class UpdateTitleEvent extends PostEvent {
  final String title;

  UpdateTitleEvent(this.title);

  @override
  List<Object> get props => [title];
}

class UpdateDescriptionEvent extends PostEvent {
  final String description;

  UpdateDescriptionEvent(this.description);

  @override
  List<Object> get props => [description];
}

class UpdateKeywordsEvent extends PostEvent {
  final List<String> keywords;

  UpdateKeywordsEvent(this.keywords);

  @override
  List<Object> get props => [keywords];
}

class UpdateStatusEvent extends PostEvent {
  final String status;

  UpdateStatusEvent(this.status);

  @override
  List<Object> get props => [status];
}

class UpdatePostEvent extends PostEvent {
  final String status;

  UpdatePostEvent(this.status);

  @override
  List<Object> get props => [status];
}

class UpdateLookingForTeamEvent extends PostEvent {
  final bool lookingForMembers;

  UpdateLookingForTeamEvent(this.lookingForMembers);

  @override
  List<Object> get props => [lookingForMembers];
}

class UpdateLookingForMentorEvent extends PostEvent {
  final bool lookingForMentor;

  UpdateLookingForMentorEvent(this.lookingForMentor);

  @override
  List<Object> get props => [lookingForMentor];
}

class UpdateTypeEvent extends PostEvent {
  final String type;

  UpdateTypeEvent(this.type);

  @override
  List<Object> get props => [type];
}

class UpdateTeamRoleEvent extends PostEvent {
  final String teamTitle;

  UpdateTeamRoleEvent(this.teamTitle);

  @override
  List<Object> get props => [teamTitle];
}

class UpdateTeamSkillsEvent extends PostEvent {
  final List<String> teamSkills;

  UpdateTeamSkillsEvent(this.teamSkills);

  @override
  List<Object> get props => [teamSkills];
}

class UpdateMentorSkillsEvent extends PostEvent {
  final List<String> mentorSkills;

  UpdateMentorSkillsEvent(this.mentorSkills);

  @override
  List<Object> get props => [mentorSkills];
}

class UpdateTeamRolesEvent extends PostEvent {
  final List<TeamRoles> teamRoleList;

  UpdateTeamRolesEvent(this.teamRoleList);

  @override
  List<Object> get props => [teamRoleList];
}

class UpdateImageUrlEvent extends PostEvent {
  final List<DocumentModel> imageUrl;

  UpdateImageUrlEvent(this.imageUrl);

  @override
  List<Object> get props => [imageUrl];
}

class UpdateLinkUrlEvent extends PostEvent {
  final String linkUrl;

  UpdateLinkUrlEvent(this.linkUrl);

  @override
  List<Object> get props => [linkUrl];
}

class ToggleLinkFieldVisibilityEvent extends PostEvent {
  final bool isLinkFieldVisible;
  ToggleLinkFieldVisibilityEvent(this.isLinkFieldVisible);

  @override
  List<Object> get props => [isLinkFieldVisible];
}
