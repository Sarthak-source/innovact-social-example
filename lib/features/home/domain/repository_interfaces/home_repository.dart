import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';

abstract class HomeRepository {
  Future<List<Project>> getProjects();
  Future<List<Thoughts>> getThoughts();
  Future<List<Ideas>> getIdeas();
  Future<Map<String, dynamic>> likeProject(int projectId);
  Future<Map<String, dynamic>> likeThought(int projectId);
  Future<Map<String, dynamic>> likeIdea(int projectId);
  Future<Map<String, dynamic>> addComments(
      String comment, int baseId, String type);

  Future<Map<String, dynamic>> connect(int userId);
  Future<Map<String, dynamic>> joinTeam(int teamId, int roleRequirementId);
  Future<Map<String, dynamic>> getTeam(int teamId);
  Future<List<User>> getUsers();
  Future<Map<String, dynamic>> removeConnect(int userId);
  Future<Map<String, dynamic>> withdrawConnect(int userId);
}
