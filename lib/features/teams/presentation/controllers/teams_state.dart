import 'package:inovact/features/teams/domain/entities/teams.dart';

class TeamsState {
  final List<Team> teams; // List of loaded teams
  final bool isLoading; // Loading indicator for fetching teams
  final String? error; // Error message, if any

  const TeamsState({
    this.teams = const [],
    this.isLoading = false,
    this.error,
  });

  // Copy constructor for immutability
  TeamsState copyWith({
    List<Team>? teams,
    bool? isLoading,
    String? error,
  }) {
    return TeamsState(
      teams: teams ?? this.teams,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
