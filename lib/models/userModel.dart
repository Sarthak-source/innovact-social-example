//need to change this to divide those to student ,professional user's model




import 'dart:convert';
import 'package:http/http.dart' as http;

class StudentModel {
  String? firstName;
  String? lastName;
  String? email;
  String? profileType;
  String? institute;
  String? location;
  bool? isProfileCompleted;
  List<String>? interests;
  String? bio; // Added bio field

  // Constructor
  StudentModel({
    this.firstName,
    this.lastName,
    this.email,
    this.profileType,
    this.institute,
    this.location,
    this.isProfileCompleted,
    this.interests,
    this.bio, // Include bio in the constructor
  });

  // Factory constructor to create a StudentModel instance from JSON
  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      profileType: json['profileType'],
      institute: json['institute'],
      location: json['location'],
      isProfileCompleted: json['isProfileCompleted'],
      interests: List<String>.from(json['interests'] ?? []),
      bio: json['bio'], // Parse bio from JSON
    );
  }

  // Method to convert StudentModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'profileType': profileType,
      'institute': institute,
      'location': location,
      'isProfileCompleted': isProfileCompleted,
      'interests': interests,
      'bio': bio, // Add bio to JSON conversion
    };
  }

  // Setter methods for each field
  void setFirstName(String? value) => firstName = value;
  void setLastName(String? value) => lastName = value;
  void setEmail(String? value) => email = value;
  void setProfileType(String? value) => profileType = value;
  void setInstitute(String? value) => institute = value;
  void setLocation(String? value) => location = value;
  void setIsProfileCompleted(bool? value) => isProfileCompleted = value;
  void setInterests(List<String>? value) => interests = value;
  void setBio(String? value) => bio = value; // Setter for bio
}


// class UserModel {
//   bool? admin;
//   String? avatar;
//   String? bio;
//   String? cognitoSub;
//   String? createdAt;
//   String? designation;
//   String? emailId;
//   String? firstName;
//   int? graduationYear;
//   int? id;
//   String? journeyStartDate;
//   String? lastName;
//   String? organization;
//   String? organizationalRole;
//   String? phoneNumber;
//   bool? profileComplete;
//   String? role;
//   String? university;
//   String? updatedAt;
//   List<UserInterest>? userInterests;
//   String? userName;
//   List<UserSkill>? userSkills;
//   String? website;
//   String? yearsOfProfessionalExperience;
//
//   UserModel({
//     this.admin,
//     this.avatar,
//     this.bio,
//     this.cognitoSub,
//     this.createdAt,
//     this.designation,
//     this.emailId,
//     this.firstName,
//     this.graduationYear,
//     this.id,
//     this.journeyStartDate,
//     this.lastName,
//     this.organization,
//     this.organizationalRole,
//     this.phoneNumber,
//     this.profileComplete,
//     this.role,
//     this.university,
//     this.updatedAt,
//     this.userInterests,
//     this.userName,
//     this.userSkills,
//     this.website,
//     this.yearsOfProfessionalExperience,
//   });
//
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       admin: json["admin"],
//       avatar: json["avatar"] ?? null,
//       bio: json["bio"] ?? null,
//       cognitoSub: json["cognito_sub"] ?? null,
//       createdAt: json["created_at"] ?? null,
//       designation: json["designation"] ?? null,
//       emailId: json["email_id"] ?? null,
//       firstName: json["first_name"] ?? null,
//       graduationYear: json["graduation_year"] ?? null,
//       id: json["id"] ?? null,
//       journeyStartDate: json["journey_start_date"] ?? null,
//       lastName: json["last_name"] ?? null,
//       organization: json["organization"] ?? null,
//       organizationalRole: json["organizational_role"] ?? null,
//       phoneNumber: json["phone_number"] ?? null,
//       profileComplete: json["profile_complete"] ?? null,
//       role: json["role"] ?? null,
//       university: json["university"] ?? null,
//       updatedAt: json["updated_at"] ?? null,
//       userInterests: json["user_interests"] != null
//           ? (json["user_interests"] as List)
//           .map((i) => UserInterest.fromJson(i))
//           .toList()
//           : null,
//       userName: json["user_name"] ?? null,
//       userSkills: json["user_skills"] != null
//           ? (json["user_skills"] as List)
//           .map((i) => UserSkill.fromJson(i))
//           .toList()
//           : null,
//       website: json["website"] ?? null,
//       yearsOfProfessionalExperience:
//       json["years_of_professional_experience"] ?? null,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "admin": admin,
//     "avatar": avatar,
//     "bio": bio,
//     "cognito_sub": cognitoSub,
//     "created_at": createdAt,
//     "designation": designation,
//     "email_id": emailId,
//     "first_name": firstName,
//     "graduation_year": graduationYear,
//     "id": id,
//     "journey_start_date": journeyStartDate,
//     "last_name": lastName,
//     "organization": organization,
//     "organizational_role": organizationalRole,
//     "phone_number": phoneNumber,
//     "profile_complete": profileComplete,
//     "role": role,
//     "university": university,
//     "updated_at": updatedAt,
//     "user_interests": userInterests?.map((i) => i.toJson()).toList(),
//     "user_name": userName,
//     "user_skills": userSkills?.map((i) => i.toJson()).toList(),
//     "website": website,
//     "years_of_professional_experience": yearsOfProfessionalExperience,
//   };
//
//   // Setters for each field
//   set setAdmin(bool? value) => admin = value;
//   set setAvatar(String? value) => avatar = value;
//   set setBio(String? value) => bio = value;
//   set setCognitoSub(String? value) => cognitoSub = value;
//   set setCreatedAt(String? value) => createdAt = value;
//   set setDesignation(String? value) => designation = value;
//   set setEmailId(String? value) => emailId = value;
//   set setFirstName(String? value) => firstName = value;
//   set setGraduationYear(int? value) => graduationYear = value;
//   set setId(int? value) => id = value;
//   set setJourneyStartDate(String? value) => journeyStartDate = value;
//   set setLastName(String? value) => lastName = value;
//   set setOrganization(String? value) => organization = value;
//   set setOrganizationalRole(String? value) => organizationalRole = value;
//   set setPhoneNumber(String? value) => phoneNumber = value;
//   set setProfileComplete(bool? value) => profileComplete = value;
//   set setRole(String? value) => role = value;
//   set setUniversity(String? value) => university = value;
//   set setUpdatedAt(String? value) => updatedAt = value;
//   set setUserInterests(List<UserInterest>? value) => userInterests = value;
//   set setUserName(String? value) => userName = value;
//   set setUserSkills(List<UserSkill>? value) => userSkills = value;
//   set setWebsite(String? value) => website = value;
//   set setYearsOfProfessionalExperience(String? value) => yearsOfProfessionalExperience = value;
// }
//
//
// class UserInterest {
//   int? id;
//   String? interest;
//
//   UserInterest({this.id, this.interest});
//
//   factory UserInterest.fromJson(Map<String, dynamic> json) {
//     return UserInterest(
//       id: json["id"] ?? null,
//       interest: json["interest"] ?? null,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "interest": interest,
//   };
// }
//
// class UserSkill {
//   String? skill;
//   String? level;
//
//   UserSkill({this.skill, this.level});
//
//   factory UserSkill.fromJson(Map<String, dynamic> json) {
//     return UserSkill(
//       skill: json["skill"] ?? null,
//       level: json["level"] ?? null,
//     );
//   }
//
//   Map<String, dynamic> toJson() => {
//     "skill": skill,
//     "level": level,
//   };
// }
