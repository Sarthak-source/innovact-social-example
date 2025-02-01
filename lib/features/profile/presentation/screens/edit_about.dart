import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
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
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    Widget buildSocialIcon(String asset, VoidCallback onPressed) {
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

    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      return Scaffold(
        appBar: AppBar(
          leading: SizedBox.shrink(),
          leadingWidth: 0,
          centerTitle: false,
          title: const Text(
            'Edit About Me',
            style: TextStyle(color: Colors.black, fontSize: 24),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          // actions: [
          //   CoinWidget(
          //     iconPath: "assets/profile_coin.svg",
          //     label:
          //         '${context.read<ProfileCubit>().state.profileData!['user_point']['points']}',
          //     onPressed: () {
          //       log("Icon pressed!");
          //     },
          //   ),
          // ],
        ),
        body: EditContainer(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                GestureDetector(
                  child: const Icon(Icons.chevron_left),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 20),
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

                // CustomTextField(
                //   label: 'Education',
                //   labelStyle: const TextStyle(
                //     color: Colors.black,
                //     fontSize: 22,
                //     fontWeight: FontWeight.w600,
                //   ),
                //   controller:
                //       context.read<ProfileScreenCubit>().educationController,
                //   hintText: 'B.Tech, CSE, 2025',
                //   maxLines: 1,
                // ),
                const SizedBox(height: 20),
                CustomTextField(
                  validator: urlValidator,
                  label: 'Relevant Link',
                  labelStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                  controller:
                      context.read<ProfileScreenCubit>().socialController,
                  hintText: 'https://www.link.com',
                  maxLines: 1,
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  validator: urlValidator,
                  label: 'GitHub',
                  labelStyle: const TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                  controller:
                      context.read<ProfileScreenCubit>().githubController,
                  hintText: 'https://www.gitbub.com',
                  maxLines: 1,
                  keyboardType: TextInputType.url,
                ),
                // Row(
                //   children: [
                //     // Detect GitHub URL and show appropriate icon
                //     if (context.read<ProfileScreenCubit>().isGitHubUrl(
                //         context.read<ProfileScreenCubit>().socialController.text))
                //       buildSocialIcon('assets/github.svg', () {
                //         // Navigate to GitHub profile
                //       }),
                //     //Detect Web URL and show appropriate icon
                //     if (context.read<ProfileScreenCubit>().isWebUrl(context
                //             .read<ProfileScreenCubit>()
                //             .socialController
                //             .text) &&
                //         !context.read<ProfileScreenCubit>().isGitHubUrl(context
                //             .read<ProfileScreenCubit>()
                //             .socialController
                //             .text))
                //       buildSocialIcon('assets/linkedin.svg', () {
                //         // Navigate to LinkedIn profile
                //       }),
                //     // Cancel icon
                //   ],
                // ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Call updateAboutMe function from cubit
                            context.read<ProfileScreenCubit>().updateAboutMe(
                                  context
                                      .read<ProfileScreenCubit>()
                                      .educationController
                                      .text
                                      .trim(), // Education
                                  context
                                      .read<ProfileScreenCubit>()
                                      .socialController
                                      .text
                                      .trim(), // Socials
                                  context
                                      .read<ProfileScreenCubit>()
                                      .githubController
                                      .text
                                      .trim(), // GitHub Profile or any other field if needed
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
                          }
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
    });
  }

  static String? urlValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL cannot be empty';
    }

    // Regular expression for URL validation
    final regex = RegExp(
      r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
      caseSensitive: false,
    );

    if (!regex.hasMatch(value)) {
      return 'Please enter a valid URL';
    }

    // Check for common URL schemes
    if (!value.startsWith('http://') && !value.startsWith('https://')) {
      return 'URL must start with http:// or https://';
    }

    return null;
  }
}
