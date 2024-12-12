import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/profile/presentation/screens/edit_about.dart';
import 'package:inovact/features/profile/presentation/screens/edit_interest.dart';
import 'package:inovact/features/profile/presentation/screens/edit_skill.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      if (state.profileData == null) {
        context.read<ProfileCubit>().fetchUserProfile();
        return const Center(child: CircularProgressIndicator());
      }

      final profileData = state.profileData!;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('About me', EditAboutMe(), context),
            const SizedBox(height: 10),
            Text(
              profileData['bio'] ?? 'No bio available',
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),
            const SizedBox(height: 20),
            _buildSocialLinks(profileData),
            const SizedBox(height: 20),
            _buildUserInfo(profileData, context),
            const SizedBox(height: 20),
            _buildSkills(profileData['user_skills'], context),
            const SizedBox(height: 20),
            _buildInterests(profileData['user_interests'], context),
          ],
        ),
      );
    });
  }

  Widget _buildSectionTitle(
      String title, Widget editScreen, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        IconButton(
          icon: SvgIconWidget(
            assetName: 'assets/edit.svg',
            size: 20,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => editScreen),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSocialLinks(Map<String, dynamic> profileData) {
    return Row(
      children: [
        _buildSocialIcon('assets/github.svg', () {
          // Navigate to GitHub profile
        }),
        _buildSocialIcon('assets/linkedin.svg', () {
          // Navigate to LinkedIn profile
        }),
      ],
    );
  }

  Widget _buildSocialIcon(String asset, VoidCallback onPressed) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(30),
      ),
      child: IconButton(
        icon: SvgIconWidget(
          assetName: asset,
          size: 22,
        ),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildUserInfo(
      Map<String, dynamic> profileData, BuildContext context) {
    return Row(
      children: [
        const Column(
          children: [
            SvgIconWidget(assetName: 'assets/school.svg', size: 20),
            SizedBox(height: 15),
            //SvgIconWidget(assetName: 'assets/profile_location.svg', size: 20),
          ],
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: (context.width * 0.80),
                child: Text(profileData['university'] ?? 'No education info',
                    overflow: TextOverflow.ellipsis)),
            const SizedBox(height: 15),
            //Text(profileData['location'] ?? 'No location info'),
          ],
        ),
      ],
    );
  }

  Widget _buildSkills(List<dynamic>? skills, BuildContext context) {
    if (skills == null || skills.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Skills', EditSkill(), context),
          const SizedBox(height: 10),
          const Text(
            'No skills added yet',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Skills', EditSkill(), context),
        const SizedBox(height: 10),
        ...skills.map((skillLevel) => _buildSkillLevel(
              skillLevel['level'] ?? 'Unknown level',
              skillLevel['list'] ?? [],
              skillLevel['progress'] ?? 0.0,
            )),
      ],
    );
  }

  Widget _buildInterests(List<dynamic>? interests, BuildContext context) {
    if (interests == null || interests.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Area of Interest', EditInterest(), context),
          const SizedBox(height: 10),
          const Text(
            'No interests added yet',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Area of Interest', EditInterest(), context),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8.0,
          children: interests.map((interest) {
            if (interest is String) {
              // If the interest is a simple string
              return BuildKeywordChip(keyword: interest);
            } else if (interest is Map<String, dynamic>) {
              // If the interest is a map, use a key, e.g., 'interest'
              return BuildKeywordChip(
                  keyword: interest['interest'] ?? 'Unknown');
            } else {
              return const SizedBox(); // Fallback for unexpected types
            }
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSkillLevel(String level, List<String> skills, double progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Skill Level Title
        Text(
          level,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),

        // Progress Indicator
        LinearProgressIndicator(
          minHeight: 6,
          value: progress,
          color: AppColors.appProgressColors,
          backgroundColor: const Color(0xFFD4E5FF),
        ),
        const SizedBox(height: 10),

        // Skills Chip Display
        if (skills.isNotEmpty)
          Wrap(
            spacing: 8.0,
            children: skills
                .map((skill) => BuildKeywordChip(keyword: skill))
                .toList(),
          )
        else
          const Text(
            'No specific skills listed',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
      ],
    );
  }
}
