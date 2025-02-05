// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:inovact/features/home/presentation/widgets/join_team_dialog.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeCubit({required this.homeRemoteDataSource}) : super(const HomeState()) {
    loadProjects(); // Load projects initially
  }

  // Change the selected tab
  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index)); // Update current index
    // Based on the tab index, load the corresponding data
    if (index == 0) {
      loadProjects(); // Load projects when index is 0
    } else if (index == 1) {
      loadIdeas(); // Load ideas when index is 1
    } else if (index == 2) {
      loadThoughts(); // Load thoughts when index is 2
    }
  }

  // Load projects
  Future<void> loadProjects() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final projects = await homeRemoteDataSource.fetchProjects();
      emit(state.copyWith(projects: projects, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Load ideas
  Future<void> loadIdeas() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final ideas = await homeRemoteDataSource.fetchIdeas();
      emit(state.copyWith(ideas: ideas, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }



  // Load thoughts
  Future<void> loadThoughts() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final thoughts = await homeRemoteDataSource.fetchThought();
      emit(state.copyWith(thoughts: thoughts, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Like a project
  Future<void> likeProject(
      int projectId, int currentLikes, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.likeProjects(projectId);
      log("Project Liked: $response");

      if (context.mounted && response['success']) {
        showSnackbar(response['data'], context);
      }

      // Assuming the response includes updated project data
      final updatedLikes = currentLikes + 1;

      // Find the updated project in the list and update it
      final updatedProjects = state.projects.map((project) {
        if (project.id == projectId) {
          return project.copyWith(
            hasLiked: true,
            projectLikes: updatedLikes,
          );
        }
        return project;
      }).toList();

      // Emit the updated state with the updated projects
      emit(state.copyWith(projects: updatedProjects));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error liking project: $e");
    }
  }

  // Like an idea
  // Like an idea
  Future<void> likeIdea(
      int ideaId, int currentLikes, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.likeIdeas(ideaId);
      log("Idea Liked: $response");

      if (context.mounted && response['success']) {
        showSnackbar(response['data'], context);
      }

      // Update likes for the idea
      final updatedLikes = currentLikes + 1;

      // Find and update the specific idea in the state
      final updatedIdeas = state.ideas.map((idea) {
        if (idea.id == ideaId) {
          return idea.copyWith(
            hasLiked: true,
            projectLikes: updatedLikes,
          );
        }
        return idea;
      }).toList();

      // Emit the updated state with the updated ideas
      emit(state.copyWith(ideas: updatedIdeas));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error liking idea: $e");
    }
  }

// Like a thought
  Future<void> likeThought(
      int thoughtId, int currentLikes, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.likeThoughts(thoughtId);
      log("Thought Liked: $response");

      if (context.mounted && response['success']) {
        showSnackbar(response['data'], context);
      }

      // Update likes for the thought
      final updatedLikes = currentLikes + 1;

      // Find and update the specific thought in the state
      final updatedThoughts = state.thoughts.map((thought) {
        if (thought.id == thoughtId) {
          return thought.copyWith(
            hasLiked: true,
            projectLikes: updatedLikes,
          );
        }
        return thought;
      }).toList();

      // Emit the updated state with the updated thoughts
      emit(state.copyWith(thoughts: updatedThoughts));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error liking thought: $e");
    }
  }

  Future<void> currentBaseProject(BaseProject? baseProject) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      emit(state.copyWith(currentBaseProject: baseProject, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  String postTypeToString(PostType type) {
    switch (type) {
      case PostType.project:
        return 'post';
      case PostType.idea:
        return 'idea';
      case PostType.thought:
        return 'thought';
      // default:
      //   throw Exception('Invalid PostType: $type');
    }
  }

  Future<bool> addComment({
    required String comment,
    required int itemId,
    required PostType type,
    required Map<String, dynamic> user,
    required BuildContext context,
  }) async {
    emit(state.copyWith(isLoading: true, error: null)); // Show loading state
    try {
      final response = await homeRemoteDataSource.addComments(
        comment, // Pass comment text
        itemId,
        postTypeToString(type), // Use type to determine the category
      );

      log("$type Comment Added: $response");

      if (context.mounted && response['success']) {
        showSnackbar(
          'Comment added successfully!',
          context,
        ); // Display success message

        // Build the new comment map from API response
        final newComment = {
          "id": response['data']['id'],
          "text": response['data']['text'],
          "created_at": response['data']['created_at'],
          "updated_at": response['data']['updated_at'],
          "user": user, // Pass user as provided
        };

        // Update the specific list of items based on the type
        switch (type) {
          case PostType.project:
            final updatedProjects = state.projects.map((project) {
              if (project.id == itemId) {
                return project.copyWith(
                  projectComments: [...project.projectComments!, newComment],
                );
              }
              return project;
            }).toList();
            emit(state.copyWith(projects: updatedProjects, isLoading: false));
            break;

          case PostType.idea:
            final updatedIdeas = state.ideas.map((idea) {
              if (idea.id == itemId) {
                return idea.copyWith(
                  projectComments: [...idea.projectComments!, newComment],
                );
              }
              return idea;
            }).toList();
            emit(state.copyWith(ideas: updatedIdeas, isLoading: false));
            break;

          case PostType.thought:
            final updatedThoughts = state.thoughts.map((thought) {
              if (thought.id == itemId) {
                return thought.copyWith(
                  projectComments: [...thought.projectComments!, newComment],
                );
              }
              return thought;
            }).toList();
            emit(state.copyWith(thoughts: updatedThoughts, isLoading: false));
            break;

          }

        return true; // Ensure a boolean is returned
      }

      return false; // Return false if success condition is not met
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));

      if (context.mounted) {
        showSnackbar('Something went wrong', context); // Display error message
      }

      log("Error adding $type comment: $e");
      return false; // Ensure a boolean is returned in case of error
    }
  }

  // Connect to a project
  Future<void> connectProject(int projectId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.connect(projectId);
      context.read<ProfileCubit>().fetchUserProfile(id: projectId.toString(),loadingNeeded: false);
      log("Project Connected: $response");

      if (context.mounted && response['success']) {
        showSnackbar('request sent', context);
      }

      // Update connections for the project

      // Find and update the specific project in the state
      final updatedProjects = state.projects.map((project) {
        if (project.id == projectId) {
          return project.copyWith(
            connectionStatus: 'request sent',
          );
        }
        return project;
      }).toList();

      // Emit the updated state with the updated projects
      emit(state.copyWith(projects: updatedProjects));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error connecting project: $e");
    }
  }
  Future<void> withdrawConnection(int projectId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.withdrawConnect(projectId);
      context.read<ProfileCubit>().fetchUserProfile(id: projectId.toString(),loadingNeeded: false);
      log("Connection withdrawn: $response");

      if (context.mounted && response['success']) {
        showSnackbar('connection withdrawn', context);
      }

      // Update connections for the project

      // Find and update the specific project in the state
      final updatedProjects = state.projects.map((project) {
        if (project.id == projectId) {
          return project.copyWith(
            connectionStatus: 'request sent',
          );
        }
        return project;
      }).toList();

      // Emit the updated state with the updated projects
      emit(state.copyWith(projects: updatedProjects));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error connecting project: $e");
    }
  }

// Connect to an idea
  Future<void> connectIdea(int ideaId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.connect(ideaId);
      log("Idea Connected: $response");

      if (context.mounted && response['success']) {
        showSnackbar('Request sent', context);
      }

      // Update connections for the idea

      // Find and update the specific idea in the state
      final updatedIdeas = state.ideas.map((idea) {
        if (idea.id == ideaId) {
          return idea.copyWith(
            connectionStatus: 'pending',
          );
        }
        return idea;
      }).toList();

      // Emit the updated state with the updated ideas
      emit(state.copyWith(ideas: updatedIdeas));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error connecting idea: $e");
    }
  }

// Connect to a thought
  Future<void> connectThought(int thoughtId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.connect(thoughtId);
      log("Thought Connected: $response");

      if (context.mounted && response['success']) {
        showSnackbar(response['data'], context);
      }

      // Update connections for the thought

      // Find and update the specific thought in the state
      final updatedThoughts = state.thoughts.map((thought) {
        if (thought.id == thoughtId) {
          return thought.copyWith(
            connectionStatus: 'updatedConnections',
          );
        }
        return thought;
      }).toList();

      // Emit the updated state with the updated thoughts
      emit(state.copyWith(thoughts: updatedThoughts));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error connecting thought: $e");
    }
  }

  Future<void> removeProjectConnection(
      int projectId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.removeConnect(projectId);
      context.read<ProfileCubit>().fetchUserProfile(id: projectId.toString(),loadingNeeded: false);
      log("Project Connection Removed: $response");

      if (context.mounted && response['success']) {
        showSnackbar('Connection removed', context);
      }

      // Update connections for the project
      final updatedProjects = state.projects.map((project) {
        if (project.id == projectId) {
          return project.copyWith(
            connectionStatus: 'disconnected',
          );
        }
        return project;
      }).toList();

      // Emit the updated state with the modified projects
      emit(state.copyWith(projects: updatedProjects));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Failed to remove connection', context);
      }

      log("Error removing project connection: $e");
    }
  }

  Future<void> removeIdeaConnection(int ideaId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.removeConnect(ideaId);
      log("Idea Connection Removed: $response");

      if (context.mounted && response['success']) {
        showSnackbar('Connection removed', context);
      }

      // Update connections for the idea
      final updatedIdeas = state.ideas.map((idea) {
        if (idea.id == ideaId) {
          return idea.copyWith(
            connectionStatus: 'disconnected',
          );
        }
        return idea;
      }).toList();

      // Emit the updated state with the modified ideas
      emit(state.copyWith(ideas: updatedIdeas));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Failed to remove connection', context);
      }

      log("Error removing idea connection: $e");
    }
  }

  Future<void> removeThoughtConnection(
      int thoughtId, BuildContext context) async {
    try {
      final response = await homeRemoteDataSource.removeConnect(thoughtId);
      log("Thought Connection Removed: $response");

      if (context.mounted && response['success']) {
        showSnackbar('Connection removed', context);
      }

      // Update connections for the thought
      final updatedThoughts = state.thoughts.map((thought) {
        if (thought.id == thoughtId) {
          return thought.copyWith(
            connectionStatus: 'disconnected',
          );
        }
        return thought;
      }).toList();

      // Emit the updated state with the modified thoughts
      emit(state.copyWith(thoughts: updatedThoughts));
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Failed to remove connection', context);
      }

      log("Error removing thought connection: $e");
    }
  }

  Future<void> getTeam(
    int teamId,
    BuildContext context,
    PostType type,
    int joinId,
  ) async {
    try {
      final response = await homeRemoteDataSource.getTeam(teamId);
      log("Thought Connected: $response");

      if (context.mounted) {
        showTeamRoleRequirementsDialog(context, response, type, joinId);
      }
    } catch (e) {
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }

      log("Error connecting thought: $e");
    }
  }

  // Logic for joinTeam
  Future<void> joinTeam({
    required int teamId,
    required int roleRequirementId,
    required PostType type,
    required int joinId,
    required BuildContext context,
  }) async {
    try {
      final response =
          await homeRemoteDataSource.joinTeam(teamId, roleRequirementId);
      log("join Team Response: $response");

      if (response['success']) {
        if (context.mounted) {
          showSnackbar('Request sent', context);
        }

        switch (type) {
          case PostType.project:
            final updatedProjects = state.projects.map((project) {
              if (project.team?.id == teamId) {
                // Ensure we reconstruct the entire team object
                final updatedTeam = project.team!.copyWith(
                  teamRequests: [...?project.team!.teamRequests, joinId],
                );
                return project.copyWith(team: updatedTeam);
              }
              return project;
            }).toList();

            emit(state.copyWith(
              projects: updatedProjects,
              isLoading: false,
            ));
            break;

          case PostType.idea:
            final updatedIdeas = state.ideas.map((idea) {
              if (idea.team?.id == teamId) {
                final updatedTeam = idea.team!.copyWith(
                  teamRequests: [...?idea.team!.teamRequests, joinId],
                );
                return idea.copyWith(team: updatedTeam);
              }
              return idea;
            }).toList();

            emit(state.copyWith(
              ideas: updatedIdeas,
              isLoading: false,
            ));
            break;

          default:
            log('Unknown type');
        }
      } else {
        log('No success response');
      }
    } catch (e) {
      log('Error sending join request: $e');
      if (context.mounted) {
        showSnackbar('Something went wrong', context);
      }
    }
  }

  Future<void> getUsers() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final response = await homeRemoteDataSource.getUsers();

      emit(state.copyWith(users: response, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
