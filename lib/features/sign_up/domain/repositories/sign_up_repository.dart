import 'package:inovact/features/sign_up/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<void> signUp(UserEntity user);
}
