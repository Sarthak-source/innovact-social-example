import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/sign_up/presentation/bloc/sign_up_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit() : super(const UserProfileState());

  final List<Map<String, dynamic>> profileOptions = [
    {"svgPath": '😁', "text": "I'm a student", "value": "student", "index": 0},
    {
      "svgPath": '😎',
      "text": "I'm an entrepreneur",
      "value": "entrepreneur",
      "index": 1
    },
    {
      "svgPath": '☺️',
      "text": "I can be a mentor",
      "value": "mentor",
      "index": 2
    },
  ];

  void selectProfileType(String profileType) {
    emit(state.copyWith(role: profileType));
  }

  void updateBasicDetails({
    required String firstName,
    required String lastName,
    required String bio,
  }) {
    emit(state.copyWith(
      firstName: firstName,
      lastName: lastName,
      bio: bio,
    ));
  }
}
