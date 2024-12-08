import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/on_boarding/data/datasources/onboarding_remote_datasource.dart';
import 'package:inovact/features/on_boarding/presentation/bloc/onboarding_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  final UserProfileRemoteDataSource userProfileRemoteDataSource;

  UserProfileCubit({required this.userProfileRemoteDataSource})
      : super(const UserProfileState());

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

  void updateProfile() async {
    try {
      // Show loading indicator
      emit(state.copyWith(isLoading: true));

      // Mapping the state to the userData map for the API call
      final userData = {
        'first_name': state.firstName,
        'last_name': state.lastName,
        'bio': state.bio,
        'email_id': state.emailId,
        'phone_number': state.phoneNumber,
        'avatar': state.avatar,
        'cognito_sub': state.cognitoSub,
        'designation': state.designation,
        'graduation_year': state.graduationYear.toString(),
        'journey_start_date': state.journeyStartDate,
        'organization': state.organization,
        'organizational_role': state.organizationalRole,
        'university': state.university,
        'website': state.website,
        'user_interests': state.userInterests,
        'user_skills': state.userSkills,
        'role': state.role,
        'user_name': state.userName,
        'years_of_professional_experience': state.yearsOfProfessionalExperience,
        'created_at': state.createdAt,
        'updated_at': state.updatedAt,
        //'location': state.location
      };

      log("meme user ${userData.toString()}");

      // Making the API call to update user profile
      final response =
          await userProfileRemoteDataSource.updateUserProfile(userData);

      // Handle response and emit new state
      if (response.statusCode == 200) {
        // Successfully updated profile
        emit(state.copyWith(
          isLoading: false,
          firstName: state.firstName,
          lastName: state.lastName,
          bio: state.bio,
          // Optionally, update other fields if needed
        ));
      } else {
        // Handle error if status code is not 200
        emit(state.copyWith(isLoading: false));
        // Add error handling logic if necessary
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false));
      // Handle error gracefully
      // Optionally log the error for debugging
      log("Error: $e");
    }
  }
}
