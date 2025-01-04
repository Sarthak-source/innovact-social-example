class Message {
  final int id;
  final int senderId;
  final int receiverId;
  final String message;
  final DateTime createdAt;
  bool isSeen;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.message,
    required this.createdAt,
    this.isSeen = false,
  });

  // Factory constructor for deserializing from JSON
  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      message: json['message'],
      createdAt: DateTime.parse(json['createdAt']),
      isSeen: json['isSeen'] ?? false,
    );
  }

  // Method for serializing to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'senderId': senderId,
      'receiverId': receiverId,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
      'isSeen': isSeen,
    };
  }

  // Method to update `isSeen` status
  void markAsSeen() {
    isSeen = true;
  }
}
