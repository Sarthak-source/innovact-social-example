import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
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
  Future<void> likeIdea(int ideaId) async {
    try {
      final response = await homeRemoteDataSource.likeIdeas(ideaId);
      log("Idea Liked: ${response['data']}");
    } catch (e) {
      log("Error liking idea: $e");
    }
  }

  // Like a thought
  Future<void> likeThought(int thoughtId) async {
    try {
      final response = await homeRemoteDataSource.likeThoughts(thoughtId);
      log("Thought Liked: ${response['data']}");

      // Optionally update the thoughts list if required
    } catch (e) {
      log("Error liking thought: $e");
    }
  }
}
