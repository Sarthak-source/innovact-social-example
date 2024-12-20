class PostState {
  final int currentStep;
  final int numberOfSteps;
  final String title;
  final String description;
  final List<String> keywords;
  final String status;
  final String teamRole;
  final List<String> mentorSkills;

  final List<String> teamSkills;
  final List<String> imageUrl;
  final String? linkUrl;
  final bool isLinkFieldVisible;
  final String? type;
  final bool isCompleted; // New property
  final bool lookingForMembers; // New property
  final bool lookingForMentors; // New property
  final bool teamOnInovact; // New property

  const PostState({
    this.currentStep = 0,
    this.numberOfSteps = 2,
    this.title = '',
    this.description = '',
    this.keywords = const [],
    this.status = 'Just started',
    this.teamRole = '',
    this.mentorSkills = const [],
    this.teamSkills = const [],
    this.imageUrl = const [],
    this.linkUrl = '',
    this.isLinkFieldVisible = false,
    this.type = '',
    this.isCompleted = false,
    this.lookingForMembers = false,
    this.lookingForMentors = false,
    this.teamOnInovact = false,
  });

  PostState copyWith({
    int? currentStep,
    int? numberOfSteps,
    String? title,
    String? description,
    List<String>? keywords,
    String? status,
    String? teamRole,
    List<String>? mentorSkills,
    List<String>? teamSkills,
    List<String>? imageUrl,
    String? linkUrl,
    bool? isLinkFieldVisible,
    String? type,
    bool? isCompleted,
    bool? lookingForMembers,
    bool? lookingForMentors,
    bool? teamOnInovact,
  }) {
    return PostState(
      currentStep: currentStep ?? this.currentStep,
      numberOfSteps: numberOfSteps ?? this.numberOfSteps,
      title: title ?? this.title,
      description: description ?? this.description,
      keywords: keywords ?? this.keywords,
      status: status ?? this.status,
      teamRole: teamRole ?? this.teamRole,
      mentorSkills: mentorSkills ?? this.mentorSkills,
      teamSkills: teamSkills ?? this.teamSkills,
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
      "documents": [],
      "link": linkUrl ?? "",
      "looking_for_members": lookingForMembers,
      "looking_for_mentors": lookingForMentors,
      "mentions": [],
      "project_tags": keywords,
      "roles_required": [],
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
      "documents": [],
      "looking_for_members": lookingForMembers,
      "looking_for_mentors": lookingForMentors,
      "team_on_inovact": teamOnInovact,
      "idea_tags": keywords,
      "roles_required": [],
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
