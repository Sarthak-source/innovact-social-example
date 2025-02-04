import 'dart:developer';

class LeaderBoardEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String role;
  final String organization;
  final String avatar;
  final int points;

  LeaderBoardEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.organization,
    required this.avatar,
    required this.points,
  });

  factory LeaderBoardEntity.fromJson(Map<String, dynamic> json) {
    return LeaderBoardEntity(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      role: json['role'],
      organization: json['organization'],
      avatar: json['avatar'],
      points: json['points'],
    );
  }
}
