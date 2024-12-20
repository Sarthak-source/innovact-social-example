import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final ImagePicker _picker = ImagePicker();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();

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

    on<UpdateLookingForTeamEvent>((event, emit) {
      emit(state.copyWith(
          lookingForMembers: event.lookingForMembers));
    });

    on<UpdateLookingForMentorEvent>((event, emit) {
      emit(state.copyWith(
          lookingForMentors: event.lookingForMentor));
    });

    on<UpdateMentorSkillsEvent>((event, emit) {
      emit(state.copyWith(mentorSkills: event.mentorSkills));
    });

    on<UpdateTeamSkillsEvent>((event, emit) {
      emit(state.copyWith(mentorSkills: event.teamSkills));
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

    on<UpdateTypeEvent>((event, emit) {
      emit(state.copyWith(type: event.type));
    });

    on<UpdateStepEvent>((event, emit) {
      emit(state.copyWith(currentStep: event.currentStep));
    });
    on<UpdateNumberOfStepEvent>((event, emit) {
      emit(state.copyWith(numberOfSteps: event.numberOfSteps));
    });
  }

  /// Pick multiple images and update state
  Future<void> pickImage(BuildContext context) async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        final List<String> imagePaths =
            images.map((image) => image.path).toList();
        add(UpdateImageUrlEvent([...imagePaths, ...state.imageUrl]));
      }
    } catch (e) {
      // Handle any errors
      debugPrint('Error picking images: $e');
    }
  }

  void addKeyword(String keyword) {
    if (keyword.isNotEmpty && !state.keywords.contains(keyword)) {
      final updatedKeywords = [...state.keywords, keyword];
      add(UpdateKeywordsEvent(updatedKeywords));
    }
  }

  // Add a method to remove a keyword
  void removeKeyword(String keyword) {
    final updatedKeywords = state.keywords.where((k) => k != keyword).toList();
    add(UpdateKeywordsEvent(updatedKeywords));
  }
}
