import 'package:inovact/features/teams/domain/entities/teams.dart';

class TeamsState {
  final List<Team> teams; // List of loaded teams
  final List<dynamic> teamMembers; // List of members for a specific team
  final List<dynamic> messages; // Messages for a specific team
  final bool isLoading; // Loading indicator for fetching teams or other actions
  final String? error; // Error message, if any
  final String? successMessage; // Success message for specific actions
  final String? errorMessage; // Success message for specific actions
  final Team? team;
  final double? progress; // Progress of document upload (0.0 to 1.0)

  const TeamsState({
    this.teams = const [],
    this.teamMembers = const [],
    this.messages = const [],
    this.isLoading = false,
    this.error,
    this.successMessage,
    this.progress,
    this.team,
    this.errorMessage,
  });

  // Copy constructor for immutability
  TeamsState copyWith({
    Team? team,
    List<Team>? teams,
    List<dynamic>? teamMembers,
    List<dynamic>? messages,
    String? errorMessage,
    bool? isLoading,
    String? error,
    String? successMessage,
    double? progress,
  }) {
    return TeamsState(
      team: team ?? this.team,
      teams: teams ?? this.teams,
      errorMessage: errorMessage ?? this.errorMessage,
      teamMembers: teamMembers ?? this.teamMembers,
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      successMessage: successMessage ?? this.successMessage,
      progress: progress ?? this.progress,
    );
  }
}
