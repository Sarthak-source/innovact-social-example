abstract class PostEvent {
  List<Object> get props => [];
}

class UpdateStepEvent extends PostEvent {
  final int currentStep;

  UpdateStepEvent(this.currentStep);

  @override
  List<Object> get props => [currentStep];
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

class UpdateMentorSkillsEvent extends PostEvent {
  final List<String> mentorSkills;

  UpdateMentorSkillsEvent(this.mentorSkills);

  @override
  List<Object> get props => [mentorSkills];
}

class UpdateTeamSkillsEvent extends PostEvent {
  final List<String> teamSkills;

  UpdateTeamSkillsEvent(this.teamSkills);

  @override
  List<Object> get props => [teamSkills];
}

class UpdateImageUrlEvent extends PostEvent {
  final List<String> imageUrl;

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
