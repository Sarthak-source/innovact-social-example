import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class EditInterest extends HookWidget {
  const EditInterest({super.key});

  @override
  Widget build(BuildContext context) {
    final bioController = useTextEditingController();

    // Use hooks for state management
    final interests = useState<List<String>>([
      "IOS developer",
      "Backend engineer",
      "Designer",
      "Legal head",
      "Marketer",
      "MongoDB",
      "Developer",
      "Backend engineer",
    ]);
    final selectedInterests = useState<List<String>>([]);

    void toggleInterest(String interest) {
      if (selectedInterests.value.contains(interest)) {
        selectedInterests.value =
            selectedInterests.value.where((i) => i != interest).toList();
      } else {
        selectedInterests.value = [...selectedInterests.value, interest];
      }
    }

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
                  iconPath: "assets/profile_coin.svg", // Your icon path
                  label: '100',
                  //'${state.profileData!['user_point']['points']}', // The label text
                  onPressed: () {
                    // Define the action when the icon is pressed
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
                    icon:
                        SvgIconWidget(assetName: 'assets/settings_profile.svg'),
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
            const Text(
              'I am interested in',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 4),
            CustomTextField(
              label: '',
              hintText: 'Marketing, machine learning, etc.',
              maxLines: 1,
              controller: bioController,
            ),
            const SizedBox(height: 16),
            const Text(
              'Location',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 4),
            const Text("Let everyone know what you’re interested in"),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: interests.value.map((interest) {
                bool isSelected = selectedInterests.value.contains(interest);
                return ChoiceChip(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  showCheckmark: false,
                  label: Text(interest),
                  selected: isSelected,
                  onSelected: (_) => toggleInterest(interest),
                  selectedColor: const Color(0xffE3EEFF),
                  backgroundColor: Colors.grey.shade200,
                  labelStyle: TextStyle(
                    color:
                        isSelected ? Colors.black : AppColors.appButtonColors,
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.appButtonColors
                        : Color.fromRGBO(156, 156, 156, 1),
                    width: 0.5,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () {
                      // Save action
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
  }
}
