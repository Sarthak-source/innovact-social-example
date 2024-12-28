import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/teams/data/data_sources/teams_api_service.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';

class TeamsCubit extends Cubit<TeamsState> {
  final TeamsRemoteDataSource teamsRemoteDataSource;

  TeamsCubit(this.teamsRemoteDataSource) : super(const TeamsState()) {
    fetchTeams();
  }

  Future<void> fetchTeams() async {
    emit(state.copyWith(isLoading: true));

    try {
      final teams = await teamsRemoteDataSource.fetchTeams();
      emit(state.copyWith(teams: teams, isLoading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Failed to load teams: $e', isLoading: false));
    }
  }

  Future<void> fetchTeamMembers(int teamId) async {
    emit(state.copyWith(isLoading: true));

    try {
      final teamMembers = await teamsRemoteDataSource.fetchTeamMembers(teamId);
      emit(state.copyWith(teamMembers: teamMembers, isLoading: false));
    } catch (e) {
      emit(state.copyWith(
          error: 'Failed to load team members: $e', isLoading: false));
    }
  }

  Future<void> fetchTeamMessages(
      int teamId, String timeStamp, int limit) async {
    emit(state.copyWith(isLoading: true));

    try {
      final messages = await teamsRemoteDataSource.fetchTeamMessages(
          teamId, timeStamp, limit);
      emit(state.copyWith(messages: messages, isLoading: false));
    } catch (e) {
      emit(state.copyWith(
          error: 'Failed to load messages: $e', isLoading: false));
    }
  }

  Future<void> addTeam(Map<String, dynamic> teamData) async {
    emit(state.copyWith(isLoading: true));

    try {
      final newTeam = await teamsRemoteDataSource.addTeam(teamData);
      emit(state.copyWith(teams: [...state.teams, newTeam], isLoading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Failed to add team: $e', isLoading: false));
    }
  }

  Future<void> acceptTeamRequest() async {
    emit(state.copyWith(isLoading: true));

    try {
      final result = await teamsRemoteDataSource.acceptTeamRequest();
      if (result == 'success') {
        emit(state.copyWith(
            successMessage: 'Team request accepted', isLoading: false));
      } else {
        emit(state.copyWith(
            error: 'Failed to accept team request', isLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(
          error: 'Error accepting team request: $e', isLoading: false));
    }
  }

  Future<void> rejectTeamRequest() async {
    emit(state.copyWith(isLoading: true));

    try {
      final result = await teamsRemoteDataSource.rejectTeamRequest();
      if (result == 'success') {
        emit(state.copyWith(
            successMessage: 'Team request rejected', isLoading: false));
      } else {
        emit(state.copyWith(
            error: 'Failed to reject team request', isLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(
          error: 'Error rejecting team request: $e', isLoading: false));
    }
  }

  Future<void> uploadDocument(
      int teamId, File file, Function(double) onProgress) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.uploadDocument(teamId, file);
      // Simulate the upload process with progress updates
      // In a real case, this would be replaced with your upload logic
      double progress = 0.0;
      while (progress < 1.0) {
        await Future.delayed(
            const Duration(milliseconds: 100)); // Simulate upload delay
        progress += 0.05; // Increment progress
        onProgress(progress); // Notify the UI about the progress
        emit(state.copyWith(
            progress: progress)); // Optionally update global state if necessary
      }

      // After upload completes, handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'Upload successful'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'Failed to upload document.'));
    }
  }
}
