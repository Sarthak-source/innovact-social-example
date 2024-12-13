import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/on_boarding/data/datasources/onboarding_remote_datasource.dart';
import 'package:inovact/features/on_boarding/presentation/bloc/onboarding_state.dart';

class UserProfileCubit extends Cubit<UserProfileState> {
  final UserProfileRemoteDataSource userProfileRemoteDataSource;

  UserProfileCubit({required this.userProfileRemoteDataSource})
      : super(const UserProfileState());

  final List<Map<String, dynamic>> selectedInterests = [];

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

  final List<Map<String, dynamic>> interests = [
    {"id": 0, "interest": "IOS developer"},
    {"id": 1, "interest": "Backend engineer"},
    {"id": 2, "interest": "Designer"},
    {"id": 3, "interest": "Legal head"},
    {"id": 4, "interest": "Marketer"},
    {"id": 5, "interest": "MongoDB"},
    {"id": 6, "interest": "Developer"},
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

  void updateInterests(List<Map<String, dynamic>> newInterests) {
    emit(state.copyWith(userInterests: newInterests));
  }

  // Toggle an interest selection
  void toggleInterest(Map<String, dynamic> interest, BuildContext context) {
    final currentInterests =
        List<Map<String, dynamic>>.from(state.userInterests);

    if (currentInterests.contains(interest)) {
      currentInterests.remove(interest);
    } else if (currentInterests.length < 5) {
      currentInterests.add(interest);
    } else {
      // Show feedback if the maximum limit is reached
      showSnackbar("Maximum 5 interests allowed", context);
      return; // Exit early without updating interests
    }

    // Use the `updateInterests` method to update the state
    updateInterests(currentInterests);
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

  void updateProfile(BuildContext context) async {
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
        'graduation_year': state.graduationYear,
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

      //Making the API call to update user profile
      final response =
          await userProfileRemoteDataSource.updateUserProfile(userData);

      // Handle response and emit new state
      if (response.statusCode == 200) {
        if (context.mounted) {
          

          context.read<ProfileCubit>().isProfileComplete(true);


          context.read<ProfileCubit>().fetchUserProfile();
        }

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
