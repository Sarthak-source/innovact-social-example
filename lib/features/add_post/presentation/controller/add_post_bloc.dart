import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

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

    on<UpdateTypeEvent>((event, emit) {
      emit(state.copyWith(type: event.type));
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
}
