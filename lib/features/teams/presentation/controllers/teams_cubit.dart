import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/teams/data/data_sources/teams_api_service.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';

class TeamsCubit extends Cubit<TeamsState> {
  final TeamsRemoteDataSource teamsRemoteDataSource;

  TeamsCubit(this.teamsRemoteDataSource) : super(const TeamsState()) {
    fetchTeams();
  }

  Future<void> fetchTeams() async {
    emit(state.copyWith(isLoading: true));

    try {
      final teams = await teamsRemoteDataSource.fetchTeams();
      emit(state.copyWith(teams: teams, isLoading: false));
    } catch (e) {
      emit(state.copyWith(error: 'Failed to load teams: $e', isLoading: false));
    }
  }
}
