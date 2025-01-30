class Actor {
  final int id;
  final String role;
  final String avatar;
  final String firstName;
  final String lastName;

  Actor({
    required this.id,
    required this.role,
    required this.avatar,
    required this.firstName,
    required this.lastName,
  });

  // fromJson method
  factory Actor.fromJson(Map<String, dynamic> json) {
    return Actor(
      id: json['id'],
      role: json['role'],
      avatar: json['avatar'],
      firstName: json['first_name'],
      lastName: json['last_name'],
    );
  }

}