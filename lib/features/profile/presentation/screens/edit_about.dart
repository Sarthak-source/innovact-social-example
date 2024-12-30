import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class EditAboutMe extends StatelessWidget {
  const EditAboutMe({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      return Scaffold(
        appBar: AppBar(
          leading: SizedBox.shrink(),
          centerTitle: false,
          title: const Text(
            'Edit About Me',
            style: TextStyle(color: Colors.black, fontSize: 24),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          actions: [
            CoinWidget(
              iconPath: "assets/profile_coin.svg",
              label: '100',
              onPressed: () {
                log("Icon pressed!");
              },
            ),
          ],
        ),
        body: EditContainer(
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
                labelStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
                controller: context.read<ProfileScreenCubit>().bioController,
                hintText: 'Describe your background',
                maxLines: 3,
                maxLength: 500,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: 'Education',
                labelStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
                controller:
                    context.read<ProfileScreenCubit>().educationController,
                hintText: 'B.Tech, CSE, 2025',
                maxLines: 1,
              ),
              const SizedBox(height: 10),
              CustomTextField(
                label: 'Socials',
                labelStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
                controller: context.read<ProfileScreenCubit>().socialController,
                hintText: 'https://www.link.com',
                maxLines: 1,
                keyboardType: TextInputType.url,
              ),
              Row(
                children: [
                  // Detect GitHub URL and show appropriate icon
                  if (context.read<ProfileScreenCubit>().isGitHubUrl(
                      context.read<ProfileScreenCubit>().socialController.text))
                    IconButton(
                      icon: const Icon(Icons.code, color: Colors.blue),
                      onPressed: () {
                        // GitHub URL tapped
                      },
                    ),
                  // Detect Web URL and show appropriate icon
                  if (context.read<ProfileScreenCubit>().isWebUrl(context
                          .read<ProfileScreenCubit>()
                          .socialController
                          .text) &&
                      !context.read<ProfileScreenCubit>().isGitHubUrl(context
                          .read<ProfileScreenCubit>()
                          .socialController
                          .text))
                    IconButton(
                      icon: const Icon(Icons.public, color: Colors.blue),
                      onPressed: () {
                        // Web URL tapped
                      },
                    ),
                  // Cancel icon
                  IconButton(
                    icon: const Icon(Icons.cancel, color: Colors.red),
                    onPressed: () {
                      context
                          .read<ProfileScreenCubit>()
                          .socialController
                          .clear();
                    },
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
                      onPressed: () {
                        // Call updateAboutMe function from cubit
                        context.read<ProfileScreenCubit>().updateAboutMe(
                              context
                                  .read<ProfileScreenCubit>()
                                  .educationController
                                  .text, // Education
                              context
                                  .read<ProfileScreenCubit>()
                                  .socialController
                                  .text, // Socials
                              '', // GitHub Profile or any other field if needed
                              context, // Context
                            );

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
  }
}
