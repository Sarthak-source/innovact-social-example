import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/Profile/presentation/controllers/Profile_state.dart';
import 'package:inovact/features/profile/data/data_sources/profile_api_service.dart';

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
    if (index == 0) {
      loadProjects(); // Load projects when index is 0
    } else if (index == 1) {
      loadIdeas(); // Load ideas when index is 1
    } else if (index == 2) {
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
}
