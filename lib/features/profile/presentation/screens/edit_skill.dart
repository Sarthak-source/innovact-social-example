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
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class EditSkill extends HookWidget {
  const EditSkill({super.key});

  @override
  Widget build(BuildContext context) {
    final expertSkillController = useTextEditingController();
    final intermediateSkillController = useTextEditingController();
    final beginnerSkillController = useTextEditingController();

    final skillLists = useState<List<Map<String, dynamic>>>([]);

    void addSkill(String level, String skill) {
      if (skill.isNotEmpty &&
          skillLists.value.where((item) => item["level"] == level).length < 5 &&
          !skillLists.value.any(
              (item) => item["level"] == level && item["skill"] == skill)) {
        final newSkill = {
          //"id": DateTime.now().millisecondsSinceEpoch,
          "skill": skill,
          "level": level,
        };
        skillLists.value = [...skillLists.value, newSkill];

        // Clear the specific text field controller
        if (level == "Expert") {
          expertSkillController.clear();
        } else if (level == "Intermediate") {
          intermediateSkillController.clear();
        } else if (level == "Beginner") {
          beginnerSkillController.clear();
        }
      }
    }

    void removeSkill(String level, String skill) {
      skillLists.value = skillLists.value
          .where((item) => !(item["level"] == level && item["skill"] == skill))
          .toList();
    }

    Widget buildSkillInput({
      required String title,
      required String level,
      required TextEditingController controller,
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
              readOnly: (skillLists.value.length == 5),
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
              onSubmitted: (value) => addSkill(level, value),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8.0,
              children: skillLists.value
                  .where((skill) => skill["level"] == level)
                  .map(
                    (skill) => BuildKeywordChip(
                      keyword: skill["skill"],
                      onDelete: () => removeSkill(level, skill["skill"]),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      );
    }

    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      return Scaffold(
        appBar: AppBar(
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
                    label: '100',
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
              const SizedBox(height: 16),
              buildSkillInput(
                title: "I'm expert in",
                level: "Expert",
                controller: expertSkillController,
              ),
              const SizedBox(height: 16),
              buildSkillInput(
                title: "Intermediate in",
                level: "Intermediate",
                controller: intermediateSkillController,
              ),
              const SizedBox(height: 16),
              buildSkillInput(
                title: "Just started learning",
                level: "Beginner",
                controller: beginnerSkillController,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 100,
                    child: ElevatedButton(
                      onPressed: () {
                        log("Skills saved: ${skillLists.value}");
                        context
                            .read<ProfileScreenCubit>()
                            .updateSkills(skillLists.value, context);

                        context.read<ProfileCubit>().fetchUserProfile();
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
  }
}
