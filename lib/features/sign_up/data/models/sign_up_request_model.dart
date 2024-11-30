import 'package:inovact/features/sign_up/domain/entities/user_entity.dart';

class UserModel {
  final String email;
  final String password;

  UserModel({required this.email, required this.password});

  // Convert to a UserEntity to pass to domain layer
  UserEntity toEntity() {
    return UserEntity(email: email, password: password);
  }
}
