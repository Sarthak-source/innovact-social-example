import 'package:inovact/features/profile/domain/entities/idea.dart';
import 'package:inovact/features/profile/domain/entities/project.dart';
import 'package:inovact/features/profile/domain/entities/thoughts.dart';

abstract class ProfileRepository {
  Future<List<Project>> getProfileProjects();
  Future<List<Thoughts>> getProfileThoughts();
  Future<List<Ideas>> getProfileIdeas();
  Future<bool> updateAvatar(String avatarUrl);
  Future<bool> updateAboutMe(String bio, String website, String githubProfile);
  Future<bool> updateSkills(List<Map<String, dynamic>> userSkills);
}
