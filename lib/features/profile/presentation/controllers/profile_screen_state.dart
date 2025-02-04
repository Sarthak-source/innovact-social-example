import 'package:image_picker/image_picker.dart';
import 'package:inovact/features/profile/domain/entities/idea.dart';
import 'package:inovact/features/profile/domain/entities/leader_board.dart';
import 'package:inovact/features/profile/domain/entities/project.dart';
import 'package:inovact/features/profile/domain/entities/thoughts.dart';

class ProfileScreenState {
  final int currentIndex; // Current tab index
  final List<Project> projects; // Loaded projects
  final List<Thoughts> thoughts; // Loaded thoughts
  final List<Ideas> ideas; // Loaded ideas
  final bool isLoading; // Loading indicator for fetching data
  final String? error; // Error message, if any
  final XFile? image;
  final List<Map<String, dynamic>> skillLists;
  final List<Map<String, dynamic>> userInterests;
  final List<LeaderBoardEntity> leaderBoard;

  const ProfileScreenState({
    this.currentIndex = 0,
    this.projects = const [],
    this.thoughts = const [],
    this.ideas = const [],
    this.userInterests = const [],
    this.skillLists = const [],
    this.isLoading = false,
    this.error,
    this.image,
    this.leaderBoard = const [],
  });

  // Copy constructor for immutability
  ProfileScreenState copyWith(
      {int? currentIndex,
      XFile? image,
      List<Map<String, dynamic>>? skillLists,
      List<Project>? projects,
      List<Thoughts>? thoughts,
      List<Ideas>? ideas,
      bool? isLoading,
      String? error,
      List<Map<String, dynamic>>? userInterests,
      List<LeaderBoardEntity>? leaderBoard}) {
    return ProfileScreenState(
      currentIndex: currentIndex ?? this.currentIndex,
      image: image ?? this.image,
      skillLists: skillLists ?? this.skillLists,
      projects: projects ?? this.projects,
      thoughts: thoughts ?? this.thoughts,
      ideas: ideas ?? this.ideas,
      userInterests: userInterests ?? this.userInterests,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      leaderBoard: leaderBoard = const [],
    );
  }
}
