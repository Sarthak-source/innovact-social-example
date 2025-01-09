class Connection {
  final int id;
  final int user1;
  final int user2;
  final String status;
  final User user;
  final User userByUser2;
  final dynamic latestMessage;
  final int numberOfUnreadMessages;

  Connection({
    required this.id,
    required this.user1,
    required this.user2,
    required this.status,
    required this.user,
    required this.userByUser2,
    this.latestMessage,
    required this.numberOfUnreadMessages,
  });

  factory Connection.fromJson(Map<String, dynamic> json) {
    return Connection(
      id: json['id'],
      user1: json['user1'],
      user2: json['user2'],
      status: json['status'],
      user: User.fromJson(json['user']),
      userByUser2: User.fromJson(json['userByUser2']),
      latestMessage: json['latestMessage']?['message']??'no new messages',
      numberOfUnreadMessages: json['numberOfUnreadMessages'],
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

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      avatar: json['avatar'],
      role: json['role'],
      userName: json['user_name'],
    );
  }
}
