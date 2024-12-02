
import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/repository_interfaces/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  final HomeRemoteDataSource remoteDataSource;

  HomeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Project>> getProjects() async {
    final projectsData = await remoteDataSource.fetchProjects();
    return projectsData;
  }
}
