import 'package:inovact/features/connections/domain/entities/connection.dart';
import 'package:inovact/features/connections/domain/entities/statastics.dart';

abstract class ConnectionsRepository {
  Future<List<Connection>> getConnections();
  Future<List<Connection>> getRequests();
  Future<ConnectionStatsDataModel> statsConnection();
}
