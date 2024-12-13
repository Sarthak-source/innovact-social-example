import 'package:flutter/foundation.dart';

class UserProfileState {
  final bool isLoading;
  final bool isProfileComplete;
  final String firstName;
  final String lastName;
  final String emailId;
  final String phoneNumber;
  final String avatar;
  final String bio;
  final String cognitoSub;
  final String designation;
  final String graduationYear;
  final String journeyStartDate;
  final String organization;
  final String organizationalRole;
  final String university;
  final String website;
  final List<Map<String,dynamic>> userInterests;
  final List<Map<String,dynamic>> userSkills;
  final String role;
  final String userName;
  final String yearsOfProfessionalExperience;
  final String createdAt;
  final String updatedAt;
  final String? location;

  const UserProfileState(
      {this.isLoading = false,
      this.isProfileComplete = false,
      this.firstName = "",
      this.lastName = "",
      this.emailId = "",
      this.phoneNumber = "",
      this.avatar = "",
      this.bio = "",
      this.cognitoSub = "",
      this.designation = "",
      this.graduationYear = "",
      this.journeyStartDate = "",
      this.organization = "",
      this.organizationalRole = "",
      this.university = "",
      this.website = "",
      this.userInterests = const [],
      this.userSkills = const [],
      this.role = "",
      this.userName = "",
      this.yearsOfProfessionalExperience = "",
      this.createdAt = "",
      this.updatedAt = "",
      this.location = ""});

  // CopyWith method to update specific fields
  UserProfileState copyWith({
    bool? isLoading,
    bool? isProfileComplete,
    String? firstName,
    String? lastName,
    String? emailId,
    String? phoneNumber,
    String? avatar,
    String? bio,
    String? cognitoSub,
    String? designation,
    String? graduationYear,
    String? journeyStartDate,
    String? organization,
    String? organizationalRole,
    String? university,
    String? website,
    List<Map<String,dynamic>>? userInterests,
    List<Map<String,dynamic>>? userSkills,
    String? role,
    String? userName,
    String? yearsOfProfessionalExperience,
    String? createdAt,
    String? updatedAt,
    String? location,
  }) {
    return UserProfileState(
      isLoading: isLoading ?? this.isLoading,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      emailId: emailId ?? this.emailId,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      cognitoSub: cognitoSub ?? this.cognitoSub,
      designation: designation ?? this.designation,
      graduationYear: graduationYear ?? this.graduationYear,
      journeyStartDate: journeyStartDate ?? this.journeyStartDate,
      organization: organization ?? this.organization,
      organizationalRole: organizationalRole ?? this.organizationalRole,
      university: university ?? this.university,
      website: website ?? this.website,
      userInterests: userInterests ?? this.userInterests,
      userSkills: userSkills ?? this.userSkills,
      role: role ?? this.role,
      userName: userName ?? this.userName,
      yearsOfProfessionalExperience:
          yearsOfProfessionalExperience ?? this.yearsOfProfessionalExperience,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      location: location ?? this.location,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserProfileState &&
        other.isLoading == isLoading &&
        other.isProfileComplete == isProfileComplete &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.emailId == emailId &&
        other.phoneNumber == phoneNumber &&
        other.avatar == avatar &&
        other.bio == bio &&
        other.cognitoSub == cognitoSub &&
        other.designation == designation &&
        other.graduationYear == graduationYear &&
        other.journeyStartDate == journeyStartDate &&
        other.organization == organization &&
        other.organizationalRole == organizationalRole &&
        other.university == university &&
        other.website == website &&
        listEquals(other.userInterests, userInterests) &&
        listEquals(other.userSkills, userSkills) &&
        other.role == role &&
        other.userName == userName &&
        other.yearsOfProfessionalExperience == yearsOfProfessionalExperience &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt &&
        other.location == location;
  }

  @override
  int get hashCode {
    return isLoading.hashCode ^
        isProfileComplete.hashCode ^
        firstName.hashCode ^
        lastName.hashCode ^
        emailId.hashCode ^
        phoneNumber.hashCode ^
        avatar.hashCode ^
        bio.hashCode ^
        cognitoSub.hashCode ^
        designation.hashCode ^
        graduationYear.hashCode ^
        journeyStartDate.hashCode ^
        organization.hashCode ^
        organizationalRole.hashCode ^
        university.hashCode ^
        website.hashCode ^
        userInterests.hashCode ^
        userSkills.hashCode ^
        role.hashCode ^
        userName.hashCode ^
        yearsOfProfessionalExperience.hashCode ^
        createdAt.hashCode ^
        location.hashCode ^
        updatedAt.hashCode;
  }
}
