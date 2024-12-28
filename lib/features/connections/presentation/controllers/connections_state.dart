import 'package:inovact/features/connections/domain/entities/connection.dart';
import 'package:inovact/features/connections/domain/entities/statastics.dart';

class ConnectionsState {
  final int currentIndex; // Current tab index
  final List<Connection> connections; // Loaded connections
  final List<Connection> requests;
  final bool isLoading; // Loading indicator for fetching data
  final String? error; // Error message, if any
  final ConnectionStatsDataModel? stats;
  const ConnectionsState({
    this.currentIndex = 0,
    this.connections = const [],
    this.requests = const [],
    this.stats,
    this.isLoading = false,
    this.error,
  });

  // Copy constructor for immutability
  ConnectionsState copyWith({
    int? currentIndex,
    List<Connection>? connections,
    List<Connection>? requests,
    bool? isLoading,
    ConnectionStatsDataModel? stats,
    String? error,
  }) {
    return ConnectionsState(
      currentIndex: currentIndex ?? this.currentIndex,
      requests: requests ?? this.requests,
      connections: connections ?? this.connections,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      stats: stats ?? this.stats,
    );
  }
}
