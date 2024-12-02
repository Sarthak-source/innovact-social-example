import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/repository_interfaces/home_repository.dart';

class GetProjectsUseCase {
  final HomeRepository repository;

  GetProjectsUseCase(this.repository);

  Future<List<Project>> call() async {
    return await repository.getProjects();
  }
}
