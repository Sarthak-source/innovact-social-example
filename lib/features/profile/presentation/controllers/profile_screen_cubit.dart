import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inovact/core/constants/couldinary_service.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/profile/data/data_sources/profile_api_service.dart';
import 'package:inovact/features/profile/domain/entities/activities.dart';
import 'package:inovact/features/profile/domain/entities/leader_board.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_state.dart';
import 'package:inovact/features/profile/presentation/screens/deactivate_account.dart';
import 'package:inovact/features/profile/presentation/screens/delete_account.dart';
import 'package:inovact/features/profile/presentation/screens/feedback_page.dart';
import 'package:inovact/features/profile/presentation/screens/other_screen.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class ProfileScreenCubit extends Cubit<ProfileScreenState> {
  final ProfileRemoteDataSource profileRemoteDataSource;
  final CloudinaryService cloudinaryService;
  final ProfileCubit profileCubit;

  ProfileScreenCubit(
      {required this.profileRemoteDataSource,
      required this.cloudinaryService,
      required this.profileCubit})
      : super(ProfileScreenState()) {
    loadProjects(); // Load projects initially

    loadProfileData();
  }

  final bioController = TextEditingController();
  final educationController = TextEditingController();
  final socialController = TextEditingController();
  final githubController = TextEditingController();

  final expertSkillController = TextEditingController();
  final intermediateSkillController = TextEditingController();
  final beginnerSkillController = TextEditingController();
  List<LeaderBoardEntity> leaderBoard = [];
  List<ActivityEntity> activity = [];
  void loadProfileData() {
    final profileData = profileCubit.state.profileData;

    if (profileData == null) {
      // Add a listener or retry fetching the data
      // profileCubit.fetchUserProfile().then((data) {
      //   if (data != null) {
      //     final List<Map<String, dynamic>> prevSkillLists =
      //         (data['user_skills'] as List<dynamic>)
      //             .map((e) => e as Map<String, dynamic>)
      //             .toList();

      //     final List<Map<String, dynamic>> prevInterestsList =
      //         (data['user_interests'] as List<dynamic>)
      //             .map((e) => e as Map<String, dynamic>)
      //             .toList();

      //     githubController.text = data['github_profile'] ?? '';

      //     bioController.text = data['bio'];

      //     socialController.text = data['website'] ?? '';

      //     emit(state.copyWith(skillLists: prevSkillLists));
      //     emit(state.copyWith(userInterests: prevInterestsList));
      //   } else {
      //     log('Profile data is null');
      //   }
      // });
    } else {
      final List<Map<String, dynamic>> prevSkillLists =
          (profileData['user_skills'] as List<dynamic>)
              .map((e) => e as Map<String, dynamic>)
              .toList();

      final List<Map<String, dynamic>> prevInterestsList =
          (profileData['user_interests'] as List<dynamic>)
              .map((e) => e as Map<String, dynamic>)
              .toList();

      emit(state.copyWith(skillLists: prevSkillLists));
      emit(state.copyWith(userInterests: prevInterestsList));
    }
  }

  void addSkill(
    String level,
    String skill,
  ) {
    log('Attempting to add skill: $skill at level: $level');
    if (skill.isNotEmpty &&
        state.skillLists.where((item) => item["level"] == level).length < 5 &&
        !state.skillLists
            .any((item) => item["level"] == level && item["skill"] == skill)) {
      // Add skill
      final newSkill = {"skill": skill, "level": level};
      log('Skill added successfully: $newSkill');
      emit(state.copyWith(skillLists: [...state.skillLists, newSkill]));

      // Clear the specific text field controller
      if (level == "Expert") {
        expertSkillController.clear();
      } else if (level == "Intermediate") {
        intermediateSkillController.clear();
      } else if (level == "Beginner") {
        beginnerSkillController.clear();
      }
    } else {
      log('Failed to add skill: $skill');
    }
  }

  void addInterests(String interest) {
    log('Attempting to add interest: $interest');
    if (interest.isNotEmpty &&
        state.userInterests
                .where((item) => item["interest"] == interest)
                .length <
            5 &&
        !state.userInterests.any((item) => item["interest"] == interest)) {
      // Add skill
      final newSkill = {"interest": interest};
      log('Interests added successfully: $newSkill');
      emit(state.copyWith(userInterests: [...state.skillLists, newSkill]));
    } else {
      log('Failed to add Interests: $interest');
    }
  }

  final List<Map<String, dynamic>> interests = [
    {"id": 0, "interest": "IOS developer"},
    {"id": 1, "interest": "Backend engineer"},
    {"id": 2, "interest": "Designer"},
    {"id": 3, "interest": "Legal head"},
    {"id": 4, "interest": "Marketer"},
    {"id": 5, "interest": "MongoDB"},
    {"id": 6, "interest": "Developer"},
  ];

  final List<Map<String, dynamic>> selectedInterests = [];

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
    emit(state.copyWith(userInterests: currentInterests));
  }

  void removeSkill(String level, String skill) {
    // Log the current skillLists before modification

    log('Before removal: ${state.skillLists}');
    log('Removing skill "$skill" at level "$level"');

    emit(state.copyWith(
      skillLists: state.skillLists
          .where((item) => !(item["level"] == level && item["skill"] == skill))
          .toList(),
    ));

    // Log the updated skillLists after modification
    log('After removal: ${state.skillLists}');
  }

  void removeInterests(String interest) {
    emit(state.copyWith(
        userInterests: state.userInterests
            .where((item) => !(item["interest"] == interest))
            .toList()));
  }

  // Change the selected tab
  void changeTab(int index) {
    emit(state.copyWith(currentIndex: index)); // Update current index
    // Based on the tab index, load the corresponding data
    if (index == 1) {
      loadProjects(); // Load projects when index is 0
    } else if (index == 2) {
      loadIdeas(); // Load ideas when index is 1
    } else if (index == 3) {
      loadThoughts(); // Load thoughts when index is 2
    }
  }

  final ImagePicker picker = ImagePicker();

  pickImage(context) async {
    final XFile? pickedImage =
        await picker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      String imageUrl = await cloudinaryService.uploadImageToCloudinary(
          filePath: pickedImage.path, filename: pickedImage.name);

      bool success = await profileRemoteDataSource.updateAvatar(imageUrl);

      if (success) {
        emit(state.copyWith(
            image: pickedImage)); // Update and emit the new state
        showSnackbar('Avatar updated successfully!', context);
        log('Image picked: ${pickedImage.path}');
      } else {
        showSnackbar('Failed to update avatar. Please try again.', context);
      }
    }
  }

  // Load projects
  Future<void> loadProjects() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final projects = await profileRemoteDataSource.fetchProfileProjects();
      emit(state.copyWith(projects: projects, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Delete Project
  Future<void> deleteProject(int projectId) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await profileRemoteDataSource.deleteProject(projectId: projectId);
      loadProjects();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Load ideas
  Future<void> loadIdeas() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final ideas = await profileRemoteDataSource.fetchProfileIdeas();
      emit(state.copyWith(ideas: ideas, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Delete Idea
  Future<void> deleteIdea(int ideaId) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await profileRemoteDataSource.deleteIdea(ideaId: ideaId);
      loadIdeas();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Load thoughts
  Future<void> loadThoughts() async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final thoughts = await profileRemoteDataSource.fetchProfileThought();
      emit(state.copyWith(thoughts: thoughts, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  // Delete Thought
  Future<void> deleteThought(int thoughtId) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      await profileRemoteDataSource.deleteThought(thoughtId: thoughtId);
      loadIdeas();
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void showPopupMenu(BuildContext context) async {
    final result = await showMenu(
      color: Colors.white,
      context: context,
      position: RelativeRect.fromLTRB(100, 80, 0, 0),
      items: [
        PopupMenuItem(
          value: 'deactivate',
          child: Text('De-activate account'),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Text('Delete account'),
        ),
        PopupMenuItem(
          value: 'feedback',
          child: Text('Send feedback'),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Text('Logout'),
        ),
      ],
      elevation: 8.0,
    );

    // Navigate to the respective pages based on the selection
    if (result == 'deactivate') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DeactivateAccountPage()),
      );
    } else if (result == 'delete') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DeleteAccountPage()),
      );
    } else if (result == 'feedback') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FeedbackPage()),
      );
    } else if (result == 'logout') {
      if (!context.mounted) return;
      //context.read<ProfileCubit>().resetProfile();
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LogoutPage()),
      );
    }
  }

  void updateAboutMe(
      String bio, String website, String githubProfile, context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success = await profileRemoteDataSource.updateAboutMe(
          bio, website, githubProfile);
      if (success) {
        emit(state.copyWith(isLoading: false));
        showSnackbar('Profile updated successfully!', context);
      } else {
        emit(state.copyWith(
            isLoading: false, error: 'Failed to update profile'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  bool isGitHubUrl(String url) {
    return url.contains('github.com');
  }

  // Function to check if URL is Web URL (not GitHub)
  bool isWebUrl(String url) {
    return Uri.parse(url).isAbsolute && !isGitHubUrl(url);
  }

  void updateSkills(List<Map<String, dynamic>> userSkills, context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success = await profileRemoteDataSource.updateSkills(userSkills);
      if (success) {
        emit(state.copyWith(isLoading: false));
        showSnackbar('Skills updated successfully!', context);
      } else {
        emit(
            state.copyWith(isLoading: false, error: 'Failed to update skills'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void updateInterests(List<Map<String, dynamic>> userSkills, context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success = await profileRemoteDataSource.updateInterests(userSkills);
      if (success) {
        emit(state.copyWith(isLoading: false));
        showSnackbar('Skills updated successfully!', context);
      } else {
        emit(
            state.copyWith(isLoading: false, error: 'Failed to update skills'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void fetchLeaderboard(context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success = await profileRemoteDataSource.fetchLeaderBoard();
      leaderBoard.clear();
      leaderBoard.addAll(success);
      emit(state.copyWith(leaderBoard: success, isLoading: false, error: null));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void fetchActivity(context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success = await profileRemoteDataSource.fetchActivity();
      activity.clear();
      activity.addAll(success);
      log('ACTIVITY LENGTH ${activity.length}');
      emit(state.copyWith(isLoading: false, error: null));
    } catch (e) {
      log('ERROR OCCURED ${e.toString()}');
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void deactivateAccount(String status, String cause, context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success =
          await profileRemoteDataSource.deactivateAccount(status, cause);
      if (success) {
        emit(state.copyWith(isLoading: false));
        showSnackbar('account deactivated successfully!', context);
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (ctx) => WelcomeScreen()),
            (val) => false);
      } else {
        emit(state.copyWith(
            isLoading: false, error: 'Failed to deactivate account'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void deleteAccount(String status, String cause, context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success =
          await profileRemoteDataSource.deleteAccount(status, cause);
      if (success) {
        emit(state.copyWith(isLoading: false));
        showSnackbar('account deleted successfully!', context);
        Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (ctx) => WelcomeScreen()),
            (val) => false);
      } else {
        emit(state.copyWith(
            isLoading: false, error: 'Failed to delete account'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void sendFeedback(String title, String body, context) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final success = await profileRemoteDataSource.sendFeedback(title, body);
      if (success) {
        emit(state.copyWith(isLoading: false));
        showSnackbar('feed back sent successfully!', context);
        Navigator.of(context).pop();
      } else {
        emit(
            state.copyWith(isLoading: false, error: 'Failed to send feedback'));
      }
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

List<String> getActivityData(ActivityEntity item) {
  String titleText = '';
  String subtitleText = '';

  if (item.activity.identifier == 'successful-signup') {
    titleText = 'Welcome Aboard';
    subtitleText = "You've successfully signed";
  } else if (item.activity.identifier == 'filing-user-skills') {
    titleText = 'Crafting Your Profile';
    subtitleText = "Skills listed";
  } else if (item.activity.identifier == 'filing-user-bio') {
    titleText = 'Crafting Your Profile';
    subtitleText = "Bio filled";
  } else if (item.activity.identifier == 'filing-website') {
    titleText = 'Crafting Your Profile';
    subtitleText = "Link added";
  } else if (item.activity.identifier == 'filing-github') {
    titleText = 'Crafting Your Profile';
    subtitleText = "Github linked";
  } else if (item.activity.identifier == 'uploading-project') {
    if (item.direction == 'negative') {
      titleText = 'Project Deleted';
      subtitleText = "Project deleted";
    } else if (item.direction == 'positive') {
      titleText = 'Project Showcase';
      subtitleText = "Project '${item.entityTitle}' uploaded ";
    } else {
      titleText = 'Project Showcase';
      subtitleText = "Project '${item.entityTitle}' uploaded ";
    }
  } else if (item.activity.identifier == 'uploading-idea') {
    if (item.direction == 'negative') {
      titleText = 'Idea Deleted';
      subtitleText = "Idea deleted";
    } else if (item.direction == 'positive') {
      titleText = 'Idea Showcase';
      subtitleText = "Idea '${item.entityTitle}' uploaded ";
    } else {
      titleText = 'Idea Showcase';
      subtitleText = "Idea '${item.entityTitle}' uploaded ";
    }
  } else if (item.activity.identifier == 'uploading-thoughts') {
    if (item.direction == 'negative') {
      titleText = item.activity.title;
      subtitleText = "Thought shared ";
    } else {
      titleText = 'Thought Deleted';
      subtitleText = "Thought deleted";
    }
  } else if (item.activity.identifier == 'getting-accepted-into-team') {
    if (item.entityTitle.isEmpty) {
      titleText = 'Team Achievements';
      subtitleText = "Team deleted, due to post deletion";
    } else {
      titleText = 'Team Achievements';
      subtitleText = "Accepted into Team '${item.entityTitle}'";
    }
  } else if (item.activity.identifier == 'completion-of-project-as-team') {
    if (item.entityTitle.isEmpty) {
      titleText = item.activity.title;
      subtitleText = "Team deleted due to post deletion";
    } else {
      titleText = item.activity.title;
      subtitleText = "Completion of '${item.entityTitle}' as a team.";
    }
  } else if (item.activity.identifier == 'looking-for-team-mentor') {
    if (item.entityTitle.isEmpty) {
      titleText = 'Seeking Collaboration';
      subtitleText = "Looking for a mentor";
    } else {
      titleText = 'Seeking Collaboration';
      subtitleText = "Looking for a mentor for '${item.entityTitle}'";
    }
  } else if (item.activity.identifier == 'looking-for-team-member') {
    if (item.entityTitle.isEmpty) {
      titleText = 'Seeking Collaboration';
      subtitleText = "Team deleted, due to post deletion";
    } else {
      titleText = 'Seeking Collaboration';
      subtitleText = "Looking for a team for '${item.entityTitle}'";
    }
  } else if (item.activity.identifier == 'daily-login') {
    titleText = 'Consistent Engagement';
    subtitleText = "Daily login";
  } else if (item.activity.identifier == 'getting-accepted-into-first-three-projects') {
    titleText = 'Project Recognition';
    subtitleText = "Successfully accepted into first 3 projects";
  } else if (item.activity.identifier == 'getting-accepted-into-first-three-ideas') {
    titleText = 'Idea Recognition';
    subtitleText = "Successfully accepted into first 3 ideas";
  } else if (item.activity.identifier == 'referral') {
    titleText = 'Building the Community';
    subtitleText = "Referral Bonus";
  } else {
    titleText = item.activity.title;
    subtitleText = "You have completed ${item.activity.title.toLowerCase()}";
  }

  return [titleText, subtitleText];
}
}
