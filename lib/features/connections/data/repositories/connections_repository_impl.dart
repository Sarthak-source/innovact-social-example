import 'package:inovact/features/connections/data/data_sources/connections_api_service.dart';
import 'package:inovact/features/connections/domain/entities/connection.dart';
import 'package:inovact/features/connections/domain/entities/statastics.dart';
import 'package:inovact/features/connections/domain/repository_interfaces/connections_repository.dart';

class ConnectionsRepositoryImpl implements ConnectionsRepository {
  final ConnectionsRemoteDataSource remoteDataSource;

  ConnectionsRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Connection>> getConnections() async {
    try {
      // Fetch connections from the API
      return await remoteDataSource.fetchConnections();
    } catch (e) {
      // Handle errors if needed
      rethrow;
    }
  }


  @override
  Future<List<Connection>> getRequests() async {
    try {
      // Fetch connections from the API
      return await remoteDataSource.fetchRequests();
    } catch (e) {
      // Handle errors if needed
      rethrow;
    }
  }

  @override
  Future<ConnectionStatsDataModel> statsConnection() async {
    try {
      // Fetch connections from the API
      return await remoteDataSource.statsConnection();
    } catch (e) {
      // Handle errors if needed
      rethrow;
    }
  }
}
