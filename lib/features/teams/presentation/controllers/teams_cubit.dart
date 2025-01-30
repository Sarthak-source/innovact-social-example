import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/teams/data/data_sources/teams_api_service.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';
import 'package:path_provider/path_provider.dart';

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

  Future<void> fetchOneTeams(int teamId) async {
    emit(state.copyWith(isLoading: true));

    try {
      final team = await teamsRemoteDataSource.fetchOneTeam(teamId);
      emit(state.copyWith(team: team, isLoading: false));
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

  Future<void> updateIdeaStatus(int ideaId, String status) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.updateIdeaStatus(ideaId, status);

      // handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'Updated successfuly'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'Failed update status'));
    }
  }

  Future<void> updateProjectStatus(int projectId, String status) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.updateProjectStatus(projectId, status);

      // handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'Updated successfuly'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'Failed update status'));
    }
  }

  Future<void> acceptJoinRequest(int requestId, int teamId) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.acceptJoinRequest(requestId);
      fetchOneTeams(teamId);

      // handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'request accepted successfuly'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'Failed to accept request'));
    }
  }

  Future<void> rejectJoinRequest(int requestId, int teamId) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.rejectJoinRequest(requestId);
      fetchOneTeams(teamId);
      // handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'request rejected successfuly'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'Failed to reject request'));
    }
  }

  Future<void> toggleAdmin(int teamId, int userId) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.toggleAdmin(teamId, userId);
      fetchOneTeams(teamId);
      // handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'admin toggled successfully'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'admin toggled request'));
    }
  }

  Future<void> deleteMember(int teamId, int userId) async {
    try {
      emit(state.copyWith(isLoading: true)); // Set loading state
      await teamsRemoteDataSource.deleteMember(teamId, userId);
      fetchOneTeams(teamId);
      // handle the success
      emit(state.copyWith(
          isLoading: false, successMessage: 'member deleted successfully'));
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, errorMessage: 'member deletion failed'));
    }
  }

  String getFileExtension(String url) {
    // Remove the query string by splitting at '?' and taking the first part
    String urlWithoutQuery = url.split('?').first;

    // Extract the part after the last period (.)
    String fileExtension = urlWithoutQuery.split('.').last;

    // Check if the extension is valid and not empty
    if (fileExtension.isNotEmpty && urlWithoutQuery.contains('.')) {
      return fileExtension;
    } else {
      return 'No valid extension';
    }
  }

  Future<String> downloadDocument(int documentId) async {
    emit(state.copyWith(isLoading: true));

    try {
      // Step 1: Fetch the download URL from the server
      final response = await teamsRemoteDataSource.downloadFile(documentId);

      // Ensure the response contains the correct data
      if (response['success'] == true) {
        final String url = response['data']['downloadUrl'];

        log('Download URL: $url');

        // Check if URL is valid
        if (url.isEmpty) {
          throw Exception('Invalid URL');
        }

        // Step 2: Get the application documents directory on iOS
        Directory directory = await getApplicationDocumentsDirectory();

        // Ensure the directory exists
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }

        // Log the directory path
        log('Directory Path: ${directory.path}');

        // Step 3: Determine the file extension from the URL
        String fileExtension = getFileExtension(url);

        log('File Extension: $fileExtension');

        // Step 4: Set the file path with the correct extension
        String savePath =
            '${directory.path}/inovact_doc_${DateTime.now()}.$fileExtension';

        // Log the save path
        log('Save Path: $savePath');

        // Step 5: Download the file using Dio
        Dio dio = Dio();
        await dio.download(
          url,
          savePath,
          options: Options(
            receiveTimeout: Duration(seconds: 60), // Use Duration object
            sendTimeout: Duration(seconds: 60), // Use Duration object
          ),
        );

        // Emit success state
        emit(state.copyWith(
            isLoading: false, successMessage: 'Download successful'));

        // Step 6: Use file_picker to allow user to select the downloaded file
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          initialDirectory:
              savePath, // Set the initial directory to where the file was saved
          // allowedExtensions: [
          //   fileExtension
          // ], // Optionally restrict to the file extension
          withData: true,
        );

        if (result != null) {
          // User picked a file, log the file path
          String filePath = result.files.single.path ?? 'No path';
          log('Picked file: $filePath');
        } else {
          log('No file selected');
        }

        // Step 7: Return the path to the saved file
        return savePath;
      } else {
        throw Exception('Failed to get valid download URL');
      }
    } catch (e) {
      emit(state.copyWith(
          error: 'Failed to download document: $e', isLoading: false));
      return Future.error('Failed to download document: $e');
    }
  }
}
