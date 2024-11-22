import 'package:flutter_bloc/flutter_bloc.dart';

// State for HomeCubit
class ConnectionsState {
  final int currentIndex;

  const ConnectionsState(this.currentIndex);
}

// Cubit to manage HomePage state
class ConnectionsCubit extends Cubit<ConnectionsState> {
  ConnectionsCubit() : super(const ConnectionsState(0));

  // Change the selected tab
  void changeTab(int index) {
    emit(ConnectionsState(index));
  }
}
