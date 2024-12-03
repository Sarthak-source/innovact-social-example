import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';

abstract class HomeRepository {
  Future<List<Project>> getProjects();
  Future<List<Thoughts>> getThoughts();
  Future<List<Ideas>> getIdeas();
  Future<Map<String, dynamic>> likeProject(int projectId);
  Future<Map<String, dynamic>> likeThought(int projectId);
  Future<Map<String, dynamic>> likeIdea(int projectId);
}
