import 'package:inovact/features/on_boarding/domain/repositories/onboarding_repository.dart';

class UpdateUserProfileUseCase {
  final UserProfileRepository userProfileRepository;

  UpdateUserProfileUseCase(this.userProfileRepository);

  Future<void> execute(Map<String, dynamic> userData) async {
    await userProfileRepository.signUp(userData);
  }
}
