import 'package:inovact/features/profile/domain/entities/idea.dart';
import 'package:inovact/features/profile/domain/entities/project.dart';
import 'package:inovact/features/profile/domain/entities/thoughts.dart';

abstract class ProfileRepository {
  Future<List<Project>> getProfileProjects();
  Future<void> deleteProject({required int projectId});
  Future<void> deleteIdea({required int ideaId});
  Future<void> deleteThought({required int thoughtId});
  Future<List<Thoughts>> getProfileThoughts();
  Future<List<Ideas>> getProfileIdeas();
  Future<bool> updateAvatar(String avatarUrl);
  Future<bool> updateAboutMe(String bio, String website, String githubProfile);
  Future<bool> updateSkills(List<Map<String, dynamic>> userSkills);
}
