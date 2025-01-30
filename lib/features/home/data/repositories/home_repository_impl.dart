import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';
import 'package:inovact/features/home/domain/repository_interfaces/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Project>> getProjects() async {
    final projectsData = await remoteDataSource.fetchProjects();
    return projectsData;
  }

  @override
  Future<List<Thoughts>> getThoughts() async {
    final thoughtsData = await remoteDataSource.fetchThought();
    return thoughtsData;
  }

  @override
  Future<List<Ideas>> getIdeas() async {
    final ideasData = await remoteDataSource.fetchIdeas();
    return ideasData;
  }

  @override
  Future<Map<String, dynamic>> likeProject(int projectId) async {
    final likeProjectResponse = await remoteDataSource.likeProjects(projectId);
    return likeProjectResponse;
  }

  @override
  Future<Map<String, dynamic>> likeThought(int thoughtId) async {
    final likeThoughtResponse = await remoteDataSource.likeThoughts(thoughtId);
    return likeThoughtResponse;
  }

  @override
  Future<Map<String, dynamic>> likeIdea(int ideaId) async {
    final likeIdeaResponse = await remoteDataSource.likeIdeas(ideaId);
    return likeIdeaResponse;
  }

  @override
  Future<Map<String, dynamic>> addComments(
      String comment, int baseId, String type) async {
    final addCommentsResponse =
        await remoteDataSource.addComments(comment, baseId, type);
    return addCommentsResponse;
  }

  @override
  Future<Map<String, dynamic>> connect(int userId) async {
    final connectResponse = await remoteDataSource.connect(userId);
    return connectResponse;
  }

  @override
  Future<Map<String, dynamic>> removeConnect(int userId) async {
    final connectResponse = await remoteDataSource.removeConnect(userId);
    return connectResponse;
  }

  @override
  Future<Map<String, dynamic>> getTeam(int teamId) async {
    final connectResponse = await remoteDataSource.getTeam(teamId);
    return connectResponse;
  }

  @override
  Future<Map<String, dynamic>> joinTeam(
      int teamId, int roleRequirementId) async {
    final connectResponse =
        await remoteDataSource.joinTeam(teamId, roleRequirementId);
    return connectResponse;
  }

  @override
  Future<List<User>> getUsers() async {
    final connectResponse = await remoteDataSource.getUsers();
    return connectResponse;
  }
  
  @override
  Future<Map<String, dynamic>> withdrawConnect(int userId) async{
   final connectResponse = await remoteDataSource.withdrawConnect(userId);
    return connectResponse;
  }

}
