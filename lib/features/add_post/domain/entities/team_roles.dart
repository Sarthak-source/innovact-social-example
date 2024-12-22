class TeamRoles {
  final bool? edit;
  final int? id;
  final String roleName;
  final List<String>? teamRoleRequirements;

  TeamRoles({
    this.edit,
    this.id,
    required this.roleName,
    required this.teamRoleRequirements,
  });

  // Copy with method
  TeamRoles copyWith({
    bool? edit,
    int? id,
    String? roleName,
    List<String>? teamRoleRequirements,
  }) {
    return TeamRoles(
      edit: edit ?? this.edit,
      id: id ?? this.id,
      roleName: roleName ?? this.roleName,
      teamRoleRequirements: teamRoleRequirements ?? this.teamRoleRequirements,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'role_name': roleName,
      'skills_required': teamRoleRequirements,
    };
  }

  // Factory method to create instance from JSON
  factory TeamRoles.fromJson(Map<String, dynamic> json) {
    return TeamRoles(
      roleName: json['role_name'],
      teamRoleRequirements: json['team_role_requirements'],
    );
  }

  @override
  String toString() {
    return 'TeamRoles(roleName: $roleName, teamRoleRequirements: $teamRoleRequirements)';
  }
}
