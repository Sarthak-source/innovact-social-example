class Connection {
  final int id;
  final int user1;
  final int user2;
  final String status;
  final User user;
  final User userByUser2;

  Connection({
    required this.id,
    required this.user1,
    required this.user2,
    required this.status,
    required this.user,
    required this.userByUser2,
  });

  // Factory method for creating a Connection from JSON
  factory Connection.fromJson(Map<String, dynamic> json) {
    return Connection(
      id: json['id'] as int,
      user1: json['user1'] as int,
      user2: json['user2'] as int,
      status: json['status'] as String,
      user: User.fromJson(json['user']),
      userByUser2: User.fromJson(json['userByUser2']),
    );
  }

  // Method for converting a Connection to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user1': user1,
      'user2': user2,
      'status': status,
      'user': user.toJson(),
      'userByUser2': userByUser2.toJson(),
    };
  }

  // CopyWith method for creating a modified copy of Connection
  Connection copyWith({
    int? id,
    int? user1,
    int? user2,
    String? status,
    User? user,
    User? userByUser2,
  }) {
    return Connection(
      id: id ?? this.id,
      user1: user1 ?? this.user1,
      user2: user2 ?? this.user2,
      status: status ?? this.status,
      user: user ?? this.user,
      userByUser2: userByUser2 ?? this.userByUser2,
    );
  }
}

class User {
  final int id;
  final String firstName;
  final String lastName;
  final String avatar;
  final String role;
  final String userName;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.avatar,
    required this.role,
    required this.userName,
  });

  // Factory method for creating a User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      avatar: json['avatar'] as String,
      role: json['role'] as String,
      userName: json['user_name'] as String,
    );
  }

  // Method for converting a User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'avatar': avatar,
      'role': role,
      'user_name': userName,
    };
  }

  // CopyWith method for creating a modified copy of User
  User copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? avatar,
    String? role,
    String? userName,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatar: avatar ?? this.avatar,
      role: role ?? this.role,
      userName: userName ?? this.userName,
    );
  }
}
