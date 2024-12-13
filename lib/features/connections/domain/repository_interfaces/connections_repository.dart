import 'package:inovact/features/connections/domain/entities/connection.dart';

abstract class ConnectionsRepository {
  Future<List<Connection>> getConnections();
  Future<List<Connection>> getRequests();
}
