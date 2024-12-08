import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/domain/entities/idea.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/domain/entities/thoughts.dart';

class HomeState {
  final int currentIndex; // Current tab index
  final List<Project> projects; // Loaded projects
  final List<Thoughts> thoughts;
  final List<Ideas> ideas;
  final BaseProject? currentBaseProject;
  final bool isLoading; // Loading indicator for fetching projects
  final String? error; // Error message, if any
  final List<User> users;
  const HomeState({
    this.currentIndex = 0,
    this.projects = const [],
    this.thoughts = const [],
    this.ideas = const [],
    this.currentBaseProject,
    this.isLoading = false,
    this.users = const [],
    this.error,
  });

  // Copy constructor for immutability
  HomeState copyWith({
    int? currentIndex,
    List<Project>? projects,
    List<Thoughts>? thoughts,
    List<Ideas>? ideas,
    List<User>? users,
    BaseProject? currentBaseProject,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      currentIndex: currentIndex ?? this.currentIndex,
      projects: projects ?? this.projects,
      thoughts: thoughts ?? this.thoughts,
      ideas: ideas ?? this.ideas,
      users: users ?? this.users,
      currentBaseProject: currentBaseProject ?? this.currentBaseProject,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
