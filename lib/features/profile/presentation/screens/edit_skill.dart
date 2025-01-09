import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_state.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class EditSkill extends HookWidget {
  const EditSkill({super.key});

  @override
  Widget build(BuildContext context) {
    Widget buildSkillInput({
      required String title,
      required String level,
      required TextEditingController controller,
      required ProfileScreenState profileScreenState,
    }) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            TextField(
              readOnly: (profileScreenState.skillLists.length == 5),
              controller: controller,
              decoration: InputDecoration(
                hintText: "Enter skills like Flutter, Figma, etc.",
                hintStyle: const TextStyle(color: Color(0xFFABABAB)),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 6.0, horizontal: 10),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide:
                      const BorderSide(color: Color(0xFFABABAB), width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide:
                      const BorderSide(color: Color(0xFFABABAB), width: 1.5),
                ),
              ),
              onSubmitted: (value) =>
                  context.read<ProfileScreenCubit>().addSkill(level, value),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8.0,
              children: profileScreenState.skillLists
                  .where((skill) => skill["level"] == level)
                  .map(
                    (skill) => BuildKeywordChip(
                      keyword: skill["skill"],
                      onDelete: () => context
                          .read<ProfileScreenCubit>()
                          .removeSkill(level, skill["skill"]),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      );
    }

    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, profileScreenState) {
        final List<Map<String, dynamic>> skillLists =
            (state.profileData!['user_skills'] as List<dynamic>)
                .map((e) => e as Map<String, dynamic>)
                .toList();

        log(state.profileData!['user_skills'].toString());

        final mutableSkillLists =
            List<Map<String, dynamic>>.from(profileScreenState.skillLists);
        mutableSkillLists.addAll(skillLists);

        // Separate lists by skill level
        final expertSkills = mutableSkillLists
            .where((skill) => skill["level"] == "Expert")
            .toList();
        final intermediateSkills = mutableSkillLists
            .where((skill) => skill["level"] == "Intermediate")
            .toList();
        final beginnerSkills = mutableSkillLists
            .where((skill) => skill["level"] == "Beginner")
            .toList();

        log("Expert Skills: $expertSkills");
        log("Intermediate Skills: $intermediateSkills");
        log("Beginner Skills: $beginnerSkills");

        return Scaffold(
          appBar: AppBar(
            leading: SizedBox.shrink(),
            leadingWidth: 0,
            centerTitle: false,
            title: const Text(
              'Profile',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.black),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16),
                child: Row(
                  children: [
                    CoinWidget(
                      iconPath: "assets/profile_coin.svg",
                      label: '${context.read<ProfileCubit>().state.profileData!['user_point']['points']}',
                      onPressed: () {
                        log("Icon pressed!");
                      },
                    ),
                    const SizedBox(width: 16),
                    Container(
                      margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(242, 242, 242, 1),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: IconButton(
                        icon: SvgIconWidget(
                            assetName: 'assets/settings_profile.svg'),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          body: EditContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  child: const Icon(Icons.chevron_left),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 16),
                buildSkillInput(
                  title: "I'm expert in",
                  level: "Expert",
                  controller:
                      context.read<ProfileScreenCubit>().expertSkillController,
                  profileScreenState: profileScreenState,
                  //prevState: expertSkills,
                ),
                const SizedBox(height: 16),
                buildSkillInput(
                  title: "Intermediate in",
                  level: "Intermediate",
                  controller: context
                      .read<ProfileScreenCubit>()
                      .intermediateSkillController,
                  profileScreenState: profileScreenState,
                  //prevState: intermediateSkills,
                ),
                const SizedBox(height: 16),
                buildSkillInput(
                  title: "Just started learning",
                  level: "Beginner",
                  controller: context
                      .read<ProfileScreenCubit>()
                      .beginnerSkillController,
                  profileScreenState: profileScreenState,
                  //prevState: beginnerSkills,
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: () async {
                          log("Skills saved: ${profileScreenState.skillLists}");
                          context.read<ProfileScreenCubit>().updateSkills(
                              profileScreenState.skillLists, context);
                          Future.delayed(Duration(seconds: 2), () {
                            if (context.mounted) {
                              context
                                  .read<ProfileCubit>()
                                  .fetchUserProfile()
                                  .then((onValue) {
                                if (context.mounted) {
                                  Navigator.pop(context);
                                }
                              });
                            }
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          backgroundColor: AppColors.appButtonColors,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        child: const Text(
                          'Save',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      });
    });
  }
}
