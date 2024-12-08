class Team {
  final int id;
  final String name;
  final String? avatar;
  final bool lookingForMentors;
  final bool lookingForMembers;
  final List<User>? teamMembers;
  final List<int>? teamRequests; // New field

  Team({
    required this.id,
    required this.name,
    this.avatar,
    required this.lookingForMentors,
    required this.lookingForMembers,
    this.teamMembers,
    this.teamRequests, // New field
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: (json['id'] as int?) ?? 0, // Default to 0 if null
      name: (json['name'] as String?) ?? 'Unknown', // Default to 'Unknown'
      avatar: json['avatar'] as String?,
      lookingForMentors: (json['looking_for_mentors'] as bool?) ?? false,
      lookingForMembers: (json['looking_for_members'] as bool?) ?? false,
      teamMembers: (json['team_members'] as List<dynamic>?)
          ?.map((member) => User.fromJson(member['user']))
          .toList(),
      teamRequests: (json['team_requests'] as List<dynamic>?)
          ?.map((request) => request['user_id'] as int)
          .toList(), // Parse user_id
    );
  }

  Team copyWith({
    int? id,
    String? name,
    String? avatar,
    bool? lookingForMentors,
    bool? lookingForMembers,
    List<User>? teamMembers,
    List<int>? teamRequests,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      lookingForMentors: lookingForMentors ?? this.lookingForMentors,
      lookingForMembers: lookingForMembers ?? this.lookingForMembers,
      teamMembers: teamMembers ?? this.teamMembers,
      teamRequests: teamRequests ?? this.teamRequests,
    );
  }
}

class User {
  final int id;
  final String firstName;
  final String lastName;
  final String userName;
  final String role;
  final bool admin;
  final String? avatar;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.userName,
    required this.role,
    required this.admin,
    this.avatar,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: (json['id'] as int?) ?? 0, // Default to 0 if null
      firstName: (json['first_name'] as String?) ?? 'Unknown',
      lastName: (json['last_name'] as String?) ?? 'Unknown',
      userName: (json['user_name'] as String?) ?? 'Unknown',
      role: (json['role'] as String?) ?? 'Unknown',
      admin: (json['admin'] as bool?) ?? false,
      avatar: json['avatar'] as String?,
    );
  }

  User copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? userName,
    String? role,
    bool? admin,
    String? avatar,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      userName: userName ?? this.userName,
      role: role ?? this.role,
      admin: admin ?? this.admin,
      avatar: avatar ?? this.avatar,
    );
  }
}
