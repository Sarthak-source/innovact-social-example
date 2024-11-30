import 'package:inovact/features/sign_up/domain/entities/user_entity.dart';
import 'package:inovact/features/sign_up/domain/repositories/sign_up_repository.dart';

class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<void> execute(UserEntity user) async {
    return repository.signUp(user);
  }
}
