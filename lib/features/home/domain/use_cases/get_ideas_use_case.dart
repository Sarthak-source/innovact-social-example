import 'package:inovact/features/home/domain/entities/thoughts.dart';
import 'package:inovact/features/home/domain/repository_interfaces/home_repository.dart';

class GetIdeasUseCase {
  final HomeRepository repository;

  GetIdeasUseCase(this.repository);

  Future<List<Thoughts>> call() async {
    return await repository.getThoughts();
  }
}
