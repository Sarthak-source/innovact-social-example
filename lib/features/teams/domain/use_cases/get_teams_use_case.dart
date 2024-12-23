import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/domain/repository_interfaces/teams_repository.dart';

class GetTeamsUseCase {
  final TeamsRepository teamsRepository;

  GetTeamsUseCase(this.teamsRepository);

  Future<List<Team>> call() async {
    return await teamsRepository.getTeams();
  }
}
