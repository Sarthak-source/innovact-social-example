import 'package:inovact/features/profile/data/data_sources/profile_api_service.dart';
import 'package:inovact/features/profile/domain/entities/idea.dart';
import 'package:inovact/features/profile/domain/entities/project.dart';
import 'package:inovact/features/profile/domain/entities/thoughts.dart';
import 'package:inovact/features/profile/domain/repository_interfaces/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Project>> getProfileProjects() async {
    final projectsData = await remoteDataSource.fetchProfileProjects();
    return projectsData;
  }

  @override
  Future<List<Thoughts>> getProfileThoughts() async {
    final thoughtsData = await remoteDataSource.fetchProfileThought();
    return thoughtsData;
  }

  @override
  Future<List<Ideas>> getProfileIdeas() async {
    final ideasData = await remoteDataSource.fetchProfileIdeas();
    return ideasData;
  }

  @override
  Future<bool> updateAvatar(String avatarUrl) async {
    final pickUpdated = await remoteDataSource.updateAvatar(avatarUrl);
    return pickUpdated;
  }

  @override
  Future<bool> updateAboutMe(
      String bio, String website, String githubProfile) async {
    final aboutMeUpdated =
        await remoteDataSource.updateAboutMe(bio, website, githubProfile);
    return aboutMeUpdated;
  }

  @override
  Future<bool> updateSkills(List<Map<String, dynamic>> userSkills) async {
    final skillsUpdated = await remoteDataSource.updateSkills(userSkills);
    return skillsUpdated;
  }

  @override
  Future<void> deleteProject({required int projectId}) async {
    final connectResponse =
        await remoteDataSource.deleteProject(projectId: projectId);
    return connectResponse;
  }

  @override
  Future<void> deleteIdea({required int ideaId}) async {
    final connectResponse = await remoteDataSource.deleteIdea(ideaId: ideaId);
    return connectResponse;
  }

  @override
  Future<void> deleteThought({required int thoughtId}) async {
    final connectResponse =
        await remoteDataSource.deleteThought(thoughtId: thoughtId);
    return connectResponse;
  }
}
