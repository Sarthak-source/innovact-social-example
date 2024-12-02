import 'package:inovact/features/home/domain/entities/project.dart';

abstract class HomeRepository {
  Future<List<Project>> getProjects();
}
