import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/Profile/presentation/controllers/Profile_state.dart';
import 'package:inovact/features/profile/data/data_sources/profile_api_service.dart';
import 'package:inovact/features/profile/presentation/screens/feedback_page.dart';
import 'package:inovact/features/profile/presentation/screens/other_screen.dart';

class ProfileScreenCubit extends Cubit<ProfileScreenState> {
  final ProfileRemoteDataSource profileRemoteDataSource;

  ProfileScreenCubit({required this.profileRemoteDataSource})
      : super(ProfileScreenState()) {
    loadProjects(); // Load projects initially
  }

  // Change the selected tab
  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index)); // Update current index
    // Based on the tab index, load the corresponding data
    if (index == 1) {
      loadProjects(); // Load projects when index is 0
    } else if (index == 2) {
      loadIdeas(); // Load ideas when index is 1
    } else if (index == 3) {
      loadThoughts(); // Load thoughts when index is 2
    }
  }

  // Load projects
  Future<void> loadProjects() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final projects = await profileRemoteDataSource.fetchProfileProjects();
      emit(state.copyWith(projects: projects, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Load ideas
  Future<void> loadIdeas() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final ideas = await profileRemoteDataSource.fetchProfileIdeas();
      emit(state.copyWith(ideas: ideas, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Load thoughts
  Future<void> loadThoughts() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final thoughts = await profileRemoteDataSource.fetchProfileThought();
      emit(state.copyWith(thoughts: thoughts, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void showPopupMenu(BuildContext context) async {
    final result = await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(100, 80, 0, 0),
      items: [
        PopupMenuItem(
          value: 'deactivate',
          child: Text('De-activate account'),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Text('Delete account'),
        ),
        PopupMenuItem(
          value: 'feedback',
          child: Text('Send feedback'),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Text('Logout'),
        ),
      ],
      elevation: 8.0,
    );

    // Navigate to the respective pages based on the selection
    if (result == 'deactivate') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DeactivateAccountPage()),
      );
    } else if (result == 'delete') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DeleteAccountPage()),
      );
    } else if (result == 'feedback') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FeedbackPage()),
      );
    } else if (result == 'logout') {
      if (!context.mounted) return;
      //context.read<ProfileCubit>().resetProfile();
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LogoutPage()),
      );
    }
  }
}
