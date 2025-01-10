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
  final List<UserSkill> skills; // List of UserSkill
  final List<AreaOfInterest> areaOfInterest; // List of AreaOfInterest
  final String? avatar;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.userName,
    required this.role,
    required this.admin,
    required this.skills,
    required this.areaOfInterest,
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
      // Handle null case for user_skills and user_interests
      skills: (json['user_skills'] as List?)
              ?.map((skill) => UserSkill.fromJson(skill))
              .toList() ??
          [], // Default to an empty list if null
      areaOfInterest: (json['user_interests'] as List?)
              ?.map((interest) =>
                  AreaOfInterest.fromJson(interest['area_of_interest']))
              .toList() ??
          [], // Default to an empty list if null
    );
  }

  User copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? userName,
    String? role,
    bool? admin,
    List<UserSkill>? skills,
    List<AreaOfInterest>? areaOfInterest,
    String? avatar,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      userName: userName ?? this.userName,
      role: role ?? this.role,
      admin: admin ?? this.admin,
      skills: skills ?? this.skills,
      areaOfInterest: areaOfInterest ?? this.areaOfInterest,
      avatar: avatar ?? this.avatar,
    );
  }
}

class UserSkill {
  final int id;
  final String skill;
  final String level;

  UserSkill({
    required this.id,
    required this.skill,
    required this.level,
  });

  factory UserSkill.fromJson(Map<String, dynamic> json) {
    return UserSkill(
      id: json['id'] as int,
      skill: json['skill'] as String,
      level: json['level'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'skill': skill,
      'level': level,
    };
  }
}

class AreaOfInterest {
  final int id;
  final String interest;

  AreaOfInterest({
    required this.id,
    required this.interest,
  });

  factory AreaOfInterest.fromJson(Map<String, dynamic> json) {
    return AreaOfInterest(
      id: json['id'] as int,
      interest: json['interest'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'interest': interest,
    };
  }
}
