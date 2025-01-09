class Message {
  final int id;
  final Sender sender;
  final Receiver receiver;
  final String message;
  final DateTime createdAt;
  final bool isSeen;

  Message({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.message,
    required this.createdAt,
    this.isSeen = false,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      sender: Sender.fromJson(json['sender']),
      receiver: Receiver.fromJson(json['receiver']),
      message: json['message'],
      createdAt: DateTime.parse(json['created_at']),
      isSeen: json['seen'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sender': sender.toJson(),
      'receiver': receiver.toJson(),
      'message': message,
      'created_at': createdAt.toIso8601String(),
      'seen': isSeen,
    };
  }

  Message copyWith({
    int? id,
    Sender? sender,
    Receiver? receiver,
    String? message,
    DateTime? createdAt,
    bool? isSeen,
  }) {
    return Message(
      id: id ?? this.id,
      sender: sender ?? this.sender,
      receiver: receiver ?? this.receiver,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isSeen: isSeen ?? this.isSeen,
    );
  }
}

class Receiver {
  final int id;
  final String firstName;
  final String lastName;
  final String role;
  final String avatar;

  Receiver({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.avatar,
  });

  factory Receiver.fromJson(Map<String, dynamic> json) {
    return Receiver(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      role: json['role'],
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'role': role,
      'avatar': avatar,
    };
  }

  Receiver copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? role,
    String? avatar,
  }) {
    return Receiver(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
    );
  }
}

class Sender {
  final int id;
  final String firstName;
  final String lastName;
  final String role;
  final String avatar;

  Sender({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.avatar,
  });

  factory Sender.fromJson(Map<String, dynamic> json) {
    return Sender(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      role: json['role'],
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'role': role,
      'avatar': avatar,
    };
  }

  Sender copyWith({
    int? id,
    String? firstName,
    String? lastName,
    String? role,
    String? avatar,
  }) {
    return Sender(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      role: role ?? this.role,
      avatar: avatar ?? this.avatar,
    );
  }
}

