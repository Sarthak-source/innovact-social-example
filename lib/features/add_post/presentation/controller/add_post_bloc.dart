import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inovact/core/constants/couldinary_service.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/features/add_post/data/data_sources/add_post_api_service.dart';
import 'package:inovact/features/add_post/domain/entities/documents.dart';
import 'package:inovact/features/add_post/domain/entities/team_roles.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final ImagePicker _picker = ImagePicker();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();
  final TextEditingController mentorSkillController = TextEditingController();
  final TextEditingController oldTeamTitleController = TextEditingController();
  final TextEditingController newTeamTitleController = TextEditingController();
  final TextEditingController oldTeamSkillController = TextEditingController();
  final TextEditingController newTeamSkillController = TextEditingController();
  final TextEditingController vacancyController = TextEditingController(text: '1');

  final AddPostApiService repository;
  final CloudinaryService cloudinaryService;

  PostBloc(this.repository, this.cloudinaryService) : super(const PostState()) {
    on<UpdateTitleEvent>((event, emit) {
      emit(state.copyWith(title: event.title));
    });

    on<UpdateDescriptionEvent>((event, emit) {
      emit(state.copyWith(description: event.description));
    });

    on<UpdatePostEvent>((event, emit) {
      emit(state.copyWith(message: event.status, isPostSuccessful: true));
    });

    on<UpdateKeywordsEvent>((event, emit) {
      emit(state.copyWith(keywords: event.keywords));
    });

    on<UpdateStatusEvent>((event, emit) {
      emit(state.copyWith(status: event.status));
    });

    on<UpdateLookingForTeamEvent>((event, emit) {
      log('VALUE ${event.lookingForMembers.toString()}');
      emit(state.copyWith(lookingForMembers: event.lookingForMembers));
    });

    on<UpdateTeamRoleEvent>((event, emit) {
      emit(state.copyWith(teamRole: event.teamTitle));
    });

    on<UpdateLookingForMentorEvent>((event, emit) {
      emit(state.copyWith(lookingForMentors: event.lookingForMentor));
    });

    on<UpdateMentorSkillsEvent>((event, emit) {
      emit(state.copyWith(mentorSkills: event.mentorSkills));
    });

    on<UpdateTeamSkillsEvent>((event, emit) {
      emit(state.copyWith(teamSkills: event.teamSkills));
    });

    on<UpdateImageUrlEvent>((event, emit) {
      emit(state.copyWith(imageUrl: event.imageUrl));
    });

    on<UpdateTeamRolesEvent>((event, emit) {
      emit(state.copyWith(teamRoleList: event.teamRoleList));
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

    on<ToggleEditEvent>((event, emit) {
      final updatedRoles = state.teamRoleList.map((role) {
        if (role.id == event.teamRoleId) {
          oldTeamTitleController.text = role.roleName;
          return role.copyWith(
              edit: !(role.edit ?? false), roleName: role.roleName);
        }
        return role.copyWith(edit: true);
      }).toList();
      emit(state.copyWith(teamRoleList: updatedRoles));
    });

    on<TeamTitleEditEvent>((event, emit) {
      final updatedRoles = state.teamRoleList.map((role) {
        if (role.id == event.teamRoleId) {
          return role.copyWith(
              edit: !(role.edit ?? false), roleName: event.teamTitle);
        }
        return role.copyWith(edit: true);
      }).toList();
      emit(state.copyWith(teamRoleList: updatedRoles));
    });

    on<TeamSkillEditEvent>((event, emit) {
      final updatedRoles = state.teamRoleList.map((role) {
        if (role.id == event.teamRoleId) {
          final existingSkills = role.teamRoleRequirements ?? [];
          List<String> updatedSkills = existingSkills.length >= 3
              ? [...event.teamSkills, ...existingSkills.sublist(0, 2)]
              : [...event.teamSkills, ...existingSkills];
          final limitedSkills = updatedSkills.take(3).toList();
          return role.copyWith(teamRoleRequirements: limitedSkills);
        }
        return role;
      }).toList();
      emit(state.copyWith(teamRoleList: updatedRoles));
    });

    on<EditProjectEvent>((event,emit){
      emit(state.copyWith(
        keywords: event.data.projectTags,
        title: event.data.title,
        type:'Idea',
        status: event.data.status,
        description: event.data.description,
        linkUrl: event.data.link,
        lookingForMembers: event.data.team!.lookingForMembers,
        lookingForMentors: event.data.team!.lookingForMentors,
      ));
    });
  }

  // Use add() to dispatch events
  Future<void> pickImage(BuildContext context) async {
    try {
      //final ImagePicker _picker = ImagePicker();
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        final List<DocumentModel> documentModels = [];

        for (final image in images) {
          final cloudinaryResponse =
              await cloudinaryService.uploadImageToCloudinary(
            filePath: image.path, filename: image.name,
            //folder: 'posts', // Folder in Cloudinary
          );

          final url = cloudinaryResponse; // Get the Cloudinary URL

          log('Cloudinary URL: $url');

          documentModels.add(DocumentModel(
            id: null,
            name: image.name,
            path: image.path,
            url: url, // Set the Cloudinary URL
            uploadedAt: DateTime.now().toIso8601String(),
          ));
        }

        // Update the state with the new document models
        add(UpdateImageUrlEvent([...documentModels, ...state.imageUrl]));
      }
    } catch (e) {
      debugPrint('Error picking images: $e');
    }
  }

  void addKeyword(String keyword) {
    if (keyword.isNotEmpty && !state.keywords.contains(keyword)) {
      final updatedKeywords = [...state.keywords, keyword];
      add(UpdateKeywordsEvent(updatedKeywords));
    }
  }

  void removeKeyword(String keyword) {
    final updatedKeywords = state.keywords.where((k) => k != keyword).toList();
    add(UpdateKeywordsEvent(updatedKeywords));
  }

  void editTeamFunction(
      String value, TeamRoles teamRole, BuildContext context) {
    if (value.isNotEmpty && teamRole.teamRoleRequirements!.length < 3) {
      List<String> newTeamSkills = List.from(teamRole.teamRoleRequirements!)
        ..add(value);
      context
          .read<PostBloc>()
          .add(TeamSkillEditEvent(teamRole.id!, newTeamSkills));
      context.read<PostBloc>().oldTeamSkillController.clear();
    }
  }

  PostType postTypeFromString(String value) {
    log("Converting value to PostType: $value"); // Log the input value

    switch (value.toLowerCase()) {
      case 'idea':
        log("Converted to PostType.idea");
        return PostType.idea;
      case 'thought':
        log("Converted to PostType.thought");
        return PostType.thought;
      case 'project':
        log("Converted to PostType.project");
        return PostType.project;
      default:
        throw ArgumentError('Invalid PostType string value: $value');
    }
  }

  Future<void> postContent(BuildContext context, PostType postType) async {
    try {
      // Prepare the post data based on the post type
      final postData = postType == PostType.thought
          ? state.toJsonForThought()
          : postType == PostType.idea
              ? state.toJsonForIdea()
              : state.toJsonForProject();

      log('Post data: $postData');

      // Dynamically call the appropriate method based on postType
      Map<String, dynamic> result;

      if (postType == PostType.thought) {
        result = await repository.createThought(postData); // For Thought
      } else if (postType == PostType.idea) {
        result = await repository.createIdeasPost(postData); // For Idea
      } else if (postType == PostType.project) {
        result = await repository.createPost(postData); // For Project
      } else {
        throw Exception('Invalid PostType: $postType');
      }

      if (result['success'] == true) {
        add(UpdatePostEvent('Post successful'));
      } else {
        add(UpdatePostEvent('Failed to post'));
      }
    } catch (e) {
      add(UpdatePostEvent('Error posting: $e'));
      debugPrint('Error posting: $e');
    }
  }

  void updateVacancyValue(int change) {
    final currentValue = int.tryParse(vacancyController.text) ?? 1;
    vacancyController.text = (currentValue + change).toString();
    //emit(state.copyWith(vacancy: vacancyController.text));  // Optional, update state if needed
  }
}
