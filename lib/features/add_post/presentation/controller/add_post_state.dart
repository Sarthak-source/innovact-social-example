class PostState {
  final int currentStep;
  final int numberOfSteps;
  final String title;
  final String description;
  final List<String> keywords;
  final String status;
  final String teamRole;
  final String mentorSkills;
  final List<String> imageUrl; // New property for image URL
  final String? linkUrl; // New property for link URL
  final bool isLinkFieldVisible;
  final String? type;

  const PostState({
    this.currentStep = 0,
    this.numberOfSteps = 2,
    this.title = '',
    this.description = '',
    this.keywords = const [],
    this.status = 'Just started',
    this.teamRole = '',
    this.mentorSkills = '',
    this.imageUrl = const [], // Default empty string for image
    this.linkUrl = '', // Default empty string for link
    this.isLinkFieldVisible = false,
    this.type = '',
  });

  PostState copyWith({
    int? currentStep,
    int? numberOfSteps,
    String? title,
    String? description,
    List<String>? keywords,
    String? status,
    String? teamRole,
    String? mentorSkills,
    List<String>? imageUrl,
    String? linkUrl,
    bool? isLinkFieldVisible,
    String? type,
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
      imageUrl: imageUrl ?? this.imageUrl, // Set image if provided
      linkUrl: linkUrl ?? this.linkUrl, // Set link if provided
      isLinkFieldVisible: isLinkFieldVisible ?? this.isLinkFieldVisible,
      type: type ?? this.type,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PostState &&
        other.currentStep == currentStep &&
        other.numberOfSteps == numberOfSteps &&
        other.title == title &&
        other.description == description &&
        _listEquals(other.keywords, keywords) &&
        other.status == status &&
        other.teamRole == teamRole &&
        other.mentorSkills == mentorSkills &&
        _listEquals(other.imageUrl, imageUrl) &&
        other.type == type &&
        other.linkUrl == linkUrl &&
        other.isLinkFieldVisible == isLinkFieldVisible;
  }

  @override
  int get hashCode {
    return currentStep.hashCode ^
        numberOfSteps.hashCode ^
        type.hashCode ^
        title.hashCode ^
        description.hashCode ^
        keywords.hashCode ^
        status.hashCode ^
        teamRole.hashCode ^
        mentorSkills.hashCode ^
        imageUrl.hashCode ^
        linkUrl.hashCode ^
        isLinkFieldVisible.hashCode;
  }

  bool _listEquals(List<String> list1, List<String> list2) {
    if (list1.length != list2.length) return false;
    for (int i = 0; i < list1.length; i++) {
      if (list1[i] != list2[i]) return false;
    }
    return true;
  }
}
