import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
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
        // If the role matches the given ID, toggle its `edit` state
        if (role.id == event.teamRoleId) {
          oldTeamTitleController.text = role.roleName;
          return role.copyWith(
              edit: !(role.edit ?? false), roleName: role.roleName);
        }
        // All other roles should have `edit` set to `false`
        return role.copyWith(edit: true);
      }).toList();

      // Ensure only one role can be in edit mode at a time
      emit(state.copyWith(teamRoleList: updatedRoles));
    });

    on<TeamTitleEditEvent>((event, emit) {
      final updatedRoles = state.teamRoleList.map((role) {
        // If the role matches the given ID, toggle its `edit` state
        if (role.id == event.teamRoleId) {
          //oldTeamTitleController.text=role.roleName;
          return role.copyWith(
              edit: !(role.edit ?? false), roleName: event.teamTitle);
        }
        // All other roles should have `edit` set to `false`
        return role.copyWith(edit: true);
      }).toList();

      // Ensure only one role can be in edit mode at a time
      emit(state.copyWith(teamRoleList: updatedRoles));
    });

    on<TeamSkillEditEvent>((event, emit) {
      final updatedRoles = state.teamRoleList.map((role) {
        if (role.id == event.teamRoleId) {
          // Start with the existing skills
          final existingSkills = role.teamRoleRequirements ?? [];

          // If there are already 3 items, remove the last one before adding new ones
          List<String> updatedSkills;
          if (existingSkills.length >= 3) {
            updatedSkills = [
              ...event.teamSkills,
              ...existingSkills.sublist(0, 2), // Keep only the first 2 items
            ];
          } else {
            updatedSkills = [
              ...event.teamSkills,
              ...existingSkills,
            ];
          }

          // Ensure the list size does not exceed 3 items
          final limitedSkills = updatedSkills.take(3).toList();

          return role.copyWith(teamRoleRequirements: limitedSkills);
        }
        return role;
      }).toList();

      emit(state.copyWith(teamRoleList: updatedRoles));
    });
  }

  /// Pick multiple images and update state
  Future<void> pickImage(BuildContext context) async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        final List<DocumentModel> documentModels = images.map((image) {
          return DocumentModel(
            id: null, // Assign null or generate a unique ID if necessary
            name: image.name, // Use image name or a default value
            url: image.path, // Use the file path as the URL
            uploadedAt:
                DateTime.now().toIso8601String(), // Use the current timestamp
          );
        }).toList();

        add(UpdateImageUrlEvent([...documentModels, ...state.imageUrl]));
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

  editTeamFunction(String value, TeamRoles teamRole, BuildContext context) {
    if (value.isNotEmpty && teamRole.teamRoleRequirements!.length < 3) {
      List<String> newTeamSkills = List.from(teamRole.teamRoleRequirements!)
        ..add(value);

      context
          .read<PostBloc>()
          .add(TeamSkillEditEvent(teamRole.id!, newTeamSkills));

      context.read<PostBloc>().oldTeamSkillController.clear();
    }
  }
}
