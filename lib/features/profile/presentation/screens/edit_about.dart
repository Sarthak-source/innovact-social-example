import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class EditAboutMe extends HookWidget {
  const EditAboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    // Use hooks for controllers
    final bioController = useTextEditingController();
    final educationController = useTextEditingController();
    //final locationController = useTextEditingController();
    final socialController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(
        leading: SizedBox.shrink(),
        centerTitle: false,
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black, fontSize: 24),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          CoinWidget(
            iconPath: "assets/profile_coin.svg", // Your icon path
            label: '100',
            //'${state.profileData!['user_point']['points']}', // The label text
            onPressed: () {
              // Define the action when the icon is pressed
              log("Icon pressed!");
            },
          ),
        ],
      ),
      body: EditContainer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              CustomTextField(
                label: 'Bio',
                labelStyle: const TextStyle(color: Colors.black, fontSize: 22,fontWeight: FontWeight.w600),
                controller: bioController,
                hintText: 'Describe your background',
                maxLines: 3,
                maxLength: 500,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: 'Education',
                labelStyle: const TextStyle(color: Colors.black, fontSize: 22,fontWeight: FontWeight.w600),
                controller: educationController,
                hintText: 'B.Tech, CSE, 2025',
                maxLines: 1,
              ),
              const ListTile(
                leading: Icon(Icons.cancel, color: Colors.red),
                title: Text('IIT Kharagpur, BTech, CSE, 2025'),
              ),
              // const SizedBox(height: 10),
              // CustomTextField(
              //   label: 'Location',
              //   labelStyle: const TextStyle(color: Colors.black, fontSize: 22,fontWeight: FontWeight.w600),
              //   controller: locationController,
              //   hintText: 'Delhi, India',
              //   maxLines: 1,
              // ),
              // const ListTile(
              //   leading: Icon(Icons.cancel, color: Colors.red),
              //   title: Text('New Delhi, India'),
              // ),
              const SizedBox(height: 10),
              CustomTextField(
                label: 'Socials',
                labelStyle: const TextStyle(color: Colors.black, fontSize: 22,fontWeight: FontWeight.w600),
                controller: socialController,
                hintText: 'https://www.link.com',
                maxLines: 1,
                keyboardType: TextInputType.url,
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
                    icon: const Icon(Icons.cancel, color: Colors.red),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 24),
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
      ),
    );
  }
}
