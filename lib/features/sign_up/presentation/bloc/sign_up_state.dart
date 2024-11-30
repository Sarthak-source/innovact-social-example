class CreateAccountState {
  final bool isLoading;
  final bool isAccountCreated;

  const CreateAccountState({
    this.isLoading = false,
    this.isAccountCreated = false,
  });

  CreateAccountState copyWith({
    bool? isLoading,
    bool? isAccountCreated,
  }) {
    return CreateAccountState(
      isLoading: isLoading ?? this.isLoading,
      isAccountCreated: isAccountCreated ?? this.isAccountCreated,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CreateAccountState &&
        other.isLoading == isLoading &&
        other.isAccountCreated == isAccountCreated;
  }

  @override
  int get hashCode => isLoading.hashCode ^ isAccountCreated.hashCode;
}
