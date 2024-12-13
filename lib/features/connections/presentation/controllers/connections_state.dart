import 'package:inovact/features/connections/domain/entities/connection.dart';

class ConnectionsState {
  final int currentIndex; // Current tab index
  final List<Connection> connections; // Loaded connections
  final List<Connection> requests;
  final bool isLoading; // Loading indicator for fetching data
  final String? error; // Error message, if any

  const ConnectionsState({
    this.currentIndex = 0,
    this.connections = const [],
    this.requests = const [],
    this.isLoading = false,
    this.error,
  });

  // Copy constructor for immutability
  ConnectionsState copyWith({
    int? currentIndex,
    List<Connection>? connections,
    List<Connection>? requests,
    bool? isLoading,
    String? error,
  }) {
    return ConnectionsState(
      currentIndex: currentIndex ?? this.currentIndex,
      requests:requests??this.requests,
      connections: connections ?? this.connections,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
