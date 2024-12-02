import 'package:inovact/features/home/domain/entities/project.dart';

class HomeState {
  final int currentIndex; // Current tab index
  final List<Project> projects; // Loaded projects
  final bool isLoading; // Loading indicator for fetching projects
  final String? error; // Error message, if any

  const HomeState({
    this.currentIndex = 0,
    this.projects = const [],
    this.isLoading = false,
    this.error,
  });

  // Copy constructor for immutability
  HomeState copyWith({
    int? currentIndex,
    List<Project>? projects,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      currentIndex: currentIndex ?? this.currentIndex,
      projects: projects ?? this.projects,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}