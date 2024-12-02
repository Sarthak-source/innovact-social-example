import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/home/data/data_sources/home_remote_datasource.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeCubit({required this.homeRemoteDataSource}) : super(const HomeState()){
    loadProjects();

  }

  // Change the selected tab
  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  // Load projects
  Future<void> loadProjects() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final projects = await homeRemoteDataSource.fetchProjects();
      emit(state.copyWith(projects: projects, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
