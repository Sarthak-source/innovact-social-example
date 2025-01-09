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

class EditInterest extends HookWidget {
  const EditInterest({super.key});

  @override
  Widget build(BuildContext context) {
    final bioController = useTextEditingController();

    // Use hooks for state management

    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, profileScreenState) {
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
                      iconPath: "assets/profile_coin.svg", // Your icon path
                      label: '${context.read<ProfileCubit>().state.profileData!['user_point']['points']}',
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
                const Text(
                  'I am interested in',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                // CustomTextField(
                //   label: '',
                //   hintText: 'Marketing, machine learning, etc.',
                //   maxLines: 1,
                //   controller: bioController,
                // ),

                TextField(
                    readOnly: (profileScreenState.userInterests.length == 5),
                    controller: bioController,
                    decoration: InputDecoration(
                      hintText: 'Marketing, machine learning, etc.',
                      hintStyle: const TextStyle(color: Color(0xFFABABAB)),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 6.0, horizontal: 10),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                            color: Color(0xFFABABAB), width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                            color: Color(0xFFABABAB), width: 1.5),
                      ),
                    ),
                    onSubmitted: (value) => context
                        .read<ProfileScreenCubit>()
                        .toggleInterest({'interest': value}, context)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8.0,
                  children: profileScreenState.userInterests
                      .map(
                        (interests) => BuildKeywordChip(
                          keyword: interests["interest"],
                          onDelete: () => context
                              .read<ProfileScreenCubit>()
                              .removeInterests(interests["interest"]),
                        ),
                      )
                      .toList(),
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
                  children: context
                      .read<ProfileScreenCubit>()
                      .interests
                      .map((interest) {
                    bool isSelected = context
                        .watch<ProfileScreenCubit>()
                        .selectedInterests
                        .contains(interest);
                    return ChoiceChip(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      showCheckmark: false,
                      label: Text(
                        interest['interest'],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w500 : FontWeight.w300,
                          color: isSelected
                              ? AppColors.appButtonColors
                              : Colors.black,
                        ),
                      ),
                      selected: isSelected,
                      onSelected: (_) => context
                          .read<ProfileScreenCubit>()
                          .toggleInterest(interest, context),
                      selectedColor: const Color(0xffE3EEFF),
                      backgroundColor: Colors.grey.shade200,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.black
                            : AppColors.appButtonColors,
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
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 100,
                      child: ElevatedButton(
                        onPressed: () {
                          log("Skills saved: ${profileScreenState.userInterests}");
                          context.read<ProfileScreenCubit>().updateInterests(
                              profileScreenState.userInterests, context);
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
      });
    });
  }
}
