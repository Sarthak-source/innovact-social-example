abstract class PostEvent {
  List<Object> get props => [];
}

class UpdateTitleEvent extends PostEvent {
  final String title;

  UpdateTitleEvent(this.title);

  @override
  List<Object> get props => [title];
}

class UpdateDescriptionEvent extends PostEvent {
  final String description;

  UpdateDescriptionEvent(this.description);

  @override
  List<Object> get props => [description];
}

class UpdateKeywordsEvent extends PostEvent {
  final List<String> keywords;

  UpdateKeywordsEvent(this.keywords);

  @override
  List<Object> get props => [keywords];
}

class UpdateStatusEvent extends PostEvent {
  final String status;

  UpdateStatusEvent(this.status);

  @override
  List<Object> get props => [status];
}

class UpdateTeamRoleEvent extends PostEvent {
  final String teamRole;

  UpdateTeamRoleEvent(this.teamRole);

  @override
  List<Object> get props => [teamRole];
}

class UpdateTypeEvent extends PostEvent {
  final String type;

  UpdateTypeEvent(this.type);

  @override
  List<Object> get props => [type];
}
