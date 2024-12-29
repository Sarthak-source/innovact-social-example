import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class EditSkill extends StatefulWidget {
  const EditSkill({super.key});

  @override
  State<EditSkill> createState() => _EditSkillState();
}

class _EditSkillState extends State<EditSkill> {
  final TextEditingController skillController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController socialsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
            const SizedBox(height: 16),
            // const Text(
            //   'I am Expert in',
            //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            // ),
            const SizedBox(height: 4),
            CustomTextField(
              label: 'Skills',
              controller: skillController,
              hintText: 'Mern stack, Figma, DaVinci, etc',
            ),
            const ListTile(
              leading: Icon(Icons.error_outline, color: Colors.red),
              title: Text('IIT Kharagpur, BTech, CSE, 2025'),
            ),
            const SizedBox(height: 16),
            // const Text(
            //   'Location',
            //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            // ),
            // const SizedBox(height: 4),
            // CustomTextField(
            //   label: 'Location',
            //   controller: locationController,
            //   hintText: 'Enter your location',
            // ),
            // const ListTile(
            //   leading: Icon(Icons.error_outline, color: Colors.red),
            //   title: Text('New Delhi, India'),
            // ),
            const SizedBox(height: 16),
            // const Text(
            //   'Socials',
            //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            // ),
            const SizedBox(height: 4),
            CustomTextField(
              label: 'Social Links',
              controller: socialsController,
              hintText: 'Enter your social links',
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.facebook, color: Colors.grey),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.linked_camera, color: Colors.grey),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.link, color: Colors.grey),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.red),
                  onPressed: () {},
                ),
              ],
            ),
             const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  width: 100,
                  child: ElevatedButton(
                    onPressed: () {},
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
