import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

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

        other.linkUrl == linkUrl &&
        other.isLinkFieldVisible == isLinkFieldVisible;
  }

  @override
  int get hashCode {
    return currentStep.hashCode ^
        numberOfSteps.hashCode ^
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

abstract class PostEvent {
  List<Object> get props => [];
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

class UpdateTeamRoleEvent extends PostEvent {
  final String teamRole;

  UpdateTeamRoleEvent(this.teamRole);

  @override
  List<Object> get props => [teamRole];
}

class UpdateMentorSkillsEvent extends PostEvent {
  final String mentorSkills;

  UpdateMentorSkillsEvent(this.mentorSkills);

  @override
  List<Object> get props => [mentorSkills];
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

class PostBloc extends Bloc<PostEvent, PostState> {
  final ImagePicker _picker = ImagePicker();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  PostBloc() : super(const PostState()) {
    on<UpdateTitleEvent>((event, emit) {
      emit(state.copyWith(title: event.title));
    });

    on<UpdateDescriptionEvent>((event, emit) {
      emit(state.copyWith(description: event.description));
    });

    on<UpdateKeywordsEvent>((event, emit) {
      emit(state.copyWith(keywords: event.keywords));
    });

    on<UpdateStatusEvent>((event, emit) {
      emit(state.copyWith(status: event.status));
    });

    on<UpdateTeamRoleEvent>((event, emit) {
      emit(state.copyWith(teamRole: event.teamRole));
    });

    on<UpdateMentorSkillsEvent>((event, emit) {
      emit(state.copyWith(mentorSkills: event.mentorSkills));
    });

    on<UpdateImageUrlEvent>((event, emit) {
      emit(state.copyWith(imageUrl: event.imageUrl));
    });

    on<UpdateLinkUrlEvent>((event, emit) {
      emit(state.copyWith(linkUrl: event.linkUrl));
    });

    on<ToggleLinkFieldVisibilityEvent>((event, emit) {
      emit(state.copyWith(isLinkFieldVisible: !state.isLinkFieldVisible));
    });
  }

  /// Pick multiple images and update state
  Future<void> pickImage(BuildContext context) async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        final List<String> imagePaths =
            images.map((image) => image.path).toList();
        add(UpdateImageUrlEvent([...imagePaths,...state.imageUrl]));
      }
    } catch (e) {
      // Handle any errors
      debugPrint('Error picking images: $e');
    }
  }
}
