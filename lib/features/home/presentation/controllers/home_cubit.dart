import 'package:flutter_bloc/flutter_bloc.dart';

// State for HomeCubit
class HomeState {
  final int currentIndex;

  const HomeState(this.currentIndex);
}

// Cubit to manage HomePage state
class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState(0));

  // Change the selected tab
  void changeTab(int index) {
    emit(HomeState(index));
  }
}
