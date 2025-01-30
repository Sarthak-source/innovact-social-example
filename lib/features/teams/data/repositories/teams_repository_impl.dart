import 'dart:io';

import 'package:inovact/features/teams/data/data_sources/teams_api_service.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/domain/repository_interfaces/teams_repository.dart';

class TeamsRepositoryImpl implements TeamsRepository {
  final TeamsRemoteDataSource teamsRemoteDataSource;

  TeamsRepositoryImpl(this.teamsRemoteDataSource);

  @override
  Future<List<Team>> getTeams() async {
    return await teamsRemoteDataSource.fetchTeams();
  }

  @override
  Future<List<Team>> getTeamMembers(int teamId) async {
    return await teamsRemoteDataSource.fetchTeamMembers(teamId);
  }

  @override
  Future<Team> getOneTeam(int teamId) async {
    return await teamsRemoteDataSource.fetchOneTeam(teamId);
  }

  @override
  Future<List<dynamic>> getTeamMessages(
      int teamId, String timeStamp, int limit) async {
    return await teamsRemoteDataSource.fetchTeamMessages(
        teamId, timeStamp, limit);
  }

  @override
  Future<Team> addTeam(Map<String, dynamic> teamData) async {
    return await teamsRemoteDataSource.addTeam(teamData);
  }

  @override
  Future<String> acceptTeamRequest() async {
    return await teamsRemoteDataSource.acceptTeamRequest();
  }

  @override
  Future<String> rejectTeamRequest() async {
    return await teamsRemoteDataSource.rejectTeamRequest();
  }

  @override
  Future<void> uploadDocument(int teamId, File file) async {
    return await teamsRemoteDataSource.uploadDocument(teamId, file);
  }

  @override
  Future<Map<String, dynamic>> downloadDocument(int documentId) async {
    return await teamsRemoteDataSource.downloadFile(documentId);
  }

  @override
  Future<void> updateIdeaStatus(int ideaId, String status) async {
    return await teamsRemoteDataSource.updateIdeaStatus(ideaId, status);
  }

  @override
  Future<void> updateProjectStatus(int projectId, String status) async {
    return await teamsRemoteDataSource.updateProjectStatus(projectId, status);
  }

  @override
  Future<void> acceptJoinRequest(int requestId) async {
    return await teamsRemoteDataSource.acceptJoinRequest(requestId);
  }

  @override
  Future<void> rejectJoinRequest(int requestId) async {
    return await teamsRemoteDataSource.rejectJoinRequest(requestId);
  }
  
  @override
  Future<void> toggledAdmin(int teamId, int userId) async{
    return await teamsRemoteDataSource.toggleAdmin(teamId,userId);
  }
  
  @override
  Future<void> deleteMember(int teamId, int userId) async{
     return await teamsRemoteDataSource.deleteMember(teamId,userId);
  }
}
