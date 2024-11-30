import 'dart:developer';

class ProfileState {
  final bool isLoading;
  final Map<String, dynamic>? profileData;
  final String? errorMessage;

  ProfileState({
    required this.isLoading,
    this.profileData,
    this.errorMessage,
  });

  factory ProfileState.loading() {
    log('ProfileState: loading');
    return ProfileState(isLoading: true);
  }

  factory ProfileState.loaded(Map<String, dynamic> profileData) {
    log('ProfileState: loaded with data: $profileData');
    return ProfileState(
      isLoading: false,
      profileData: profileData,
    );
  }

  factory ProfileState.error(String errorMessage) {
    log('ProfileState: error with message: $errorMessage');
    return ProfileState(
      isLoading: false,
      errorMessage: errorMessage,
    );
  }
}
