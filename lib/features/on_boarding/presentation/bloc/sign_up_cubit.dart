import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/on_boarding/presentation/bloc/sign_up_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit() : super(const UserProfileState());

  final List<String> selectedInterests = [];

  final List<Map<String, dynamic>> profileOptions = [
    {
      "svgPath": '😁',
      "text": "I'm a student",
      "value": "student",
      "index": 0,
    },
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

  final interests = [
    "IOS developer",
    "Backend engineer",
    "Designer",
    "Legal head",
    "Marketer",
    "MongoDB",
    "Developer",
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

  void updateMoreAboutYou(
      {required String instituteName,
      required String graduationYear,
      required String location,
      String? degree,
      String? organization,
      String? organizationalRole}) {
    emit(state.copyWith(
      university: instituteName,
      graduationYear: graduationYear,
      organization: organization,
      location: location,
      designation:
          degree ?? state.designation, // Update only if degree is provided
      organizationalRole: organizationalRole ?? state.organizationalRole,
    ));
  }

  void updateInterests(List<String> newInterests) {
    emit(state.copyWith(userInterests: newInterests));
  }

  // Toggle an interest selection
  void toggleInterest(String interest) {
    final currentInterests = List<String>.from(
        state.userInterests); // Make a copy of the current selected interests
    if (currentInterests.contains(interest)) {
      currentInterests.remove(interest);
    } else {
      currentInterests.add(interest);
    }

    // Emit the updated state
    emit(state.copyWith(userInterests: currentInterests));
  }

  void logData() {
    log("\nCurrent User Profile:");
    log("First Name: ${state.firstName}");
    log("Last Name: ${state.lastName}");
    log("Bio: ${state.bio}");
    log("University: ${state.university}");
    log("Graduation Year: ${state.graduationYear}");
    log("Location: ${state.location}");
    log("Role: ${state.role}");
    log("Selected Interests: ${state.userInterests.join(', ')}");
  }
}
