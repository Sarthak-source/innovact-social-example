import 'dart:io';

import 'package:inovact/features/teams/domain/entities/teams.dart';

abstract class TeamsRepository {
  Future<List<Team>> getTeams();
  Future<List<Team>> getTeamMembers(int teamId);
  Future<Team> getOneTeam(int teamId);
  Future<List<dynamic>> getTeamMessages(
      int teamId, String timeStamp, int limit);
  Future<Team> addTeam(Map<String, dynamic> teamData);
  Future<String> acceptTeamRequest();
  Future<String> rejectTeamRequest();
  Future<void> uploadDocument(int teamId, File file);
  Future<void> updateIdeaStatus(int ideaId, String status);
  Future<void> acceptJoinRequest(int requestId);
  Future<void> rejectJoinRequest(int requestId);
  Future<void> toggledAdmin(int teamId,int userId);
  Future<void> deleteMember(int teamId,int userId);
  Future<void> updateProjectStatus(int projectId, String status);
  Future<Map<String, dynamic>> downloadDocument(int documentId);
}
