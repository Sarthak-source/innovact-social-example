import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/connections/data/data_sources/connections_api_service.dart';
import 'package:inovact/features/connections/domain/entities/connection.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_state.dart';

class ConnectionsCubit extends Cubit<ConnectionsState> {
  final ConnectionsRemoteDataSource connectionsRemoteDataSource;

  ConnectionsCubit({required this.connectionsRemoteDataSource})
      : super(const ConnectionsState()) {
    loadConnections(); // Load connections initially
    statsConnection();

  }

  // Change the selected tab
  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  // Load connections
  Future<void> loadConnections() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final connections = await connectionsRemoteDataSource.fetchConnections();
      emit(state.copyWith(connections: connections, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> loadRequests() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final requests = await connectionsRemoteDataSource.fetchRequests();
      emit(state.copyWith(requests: requests, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> removeConnection(int userId) async {
    emit(state.copyWith( error: null)); // Show loading state
    try {
      // Call the remove connection API
      final response =
          await connectionsRemoteDataSource.removeConnection(userId);

      if (response == 'success') {
        // Find the connection to remove
        final updatedConnections = List<Connection>.from(state.connections)
          ..removeWhere((connection) => connection.user1 == userId);

        final updatedRequests = List<Connection>.from(state.requests)
          ..removeWhere((request) => request.user1 == userId);

        // Update the state without reloading the connections
        emit(state.copyWith(
            connections: updatedConnections,
            requests: updatedRequests,
            isLoading: false)); // Hide loading
      } else {
        // Handle error response
        emit(state.copyWith(
            isLoading: false, error: 'Failed to remove connection'));
      }
    } catch (e) {
      emit(state.copyWith(
          isLoading: false, error: e.toString())); // Catch any error
    }
  }

  statsConnection() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final stats = await connectionsRemoteDataSource.statsConnection();
      emit(state.copyWith(stats: stats, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
