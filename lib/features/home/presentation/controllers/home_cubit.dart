import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';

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
  
}
