class ConnectionStatsDataModel {
  final bool success;
  final dynamic errorCode;
  final dynamic errorMessage;
  final Data data;

  ConnectionStatsDataModel({
    required this.success,
    required this.errorCode,
    required this.errorMessage,
    required this.data,
  });

  factory ConnectionStatsDataModel.fromJson(Map<String, dynamic> json) {
    return ConnectionStatsDataModel(
      success: json['success'],
      errorCode: json['errorCode'],
      errorMessage: json['errorMessage'],
      data: Data.fromJson(json['data']),
    );
  }
}

class Data {
  final int totalConnections;
  final int lastWeeksConnections;
  final int percentageGrowth;

  Data({
    required this.totalConnections,
    required this.lastWeeksConnections,
    required this.percentageGrowth,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      totalConnections: json['totalConnections'],
      lastWeeksConnections: json['lastWeeksConnections'],
      percentageGrowth: json['percentageGrowth'],
    );
  }
}
