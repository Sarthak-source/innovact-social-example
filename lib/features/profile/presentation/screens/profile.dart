// ignore_for_file: unused_import

import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/string_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/Profile/presentation/controllers/Profile_state.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_cubit.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_cubit.dart';
import 'package:inovact/features/profile/presentation/screens/feedback_page.dart';
import 'package:inovact/features/profile/presentation/screens/image_crop.dart';
import 'package:inovact/features/profile/presentation/screens/other_screen.dart';
import 'package:inovact/features/profile/presentation/screens/self_about.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/shimmer_loader.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class ProfileScreen extends HookWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //final ImagePicker picker = ImagePicker();
    //final image = useState<XFile?>(null);
    //final croppedImage = useState<CropResult?>(null);
    //final cropController = CropController();

    return DefaultTabController(
      length: 4,
      child: BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
        if (state.isLoading) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
            ),
            body: Center(
                child: CircularProgressIndicator
                    .adaptive()), // Show loading indicator
          );
        } else if (state.profileData == null) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
            ),
            body: Center(
                child: Text('Something went wrong')), // Show loading indicator
          );
        } else {
          //
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              actions: [
                CoinWidget(
                  iconPath: "assets/profile_coin.svg", // Your icon path
                  label:
                      '${state.profileData!['user_point']['points']}', // The label text
                  onPressed: () {
                    // Define the action when the icon is pressed
                    log("Icon pressed!");
                  },
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: IconButton(
                    icon: SvgIconWidget(assetName: 'assets/share_profile.svg'),
                    onPressed: () => context
                        .read<ProfileScreenCubit>()
                        .showPopupMenu(context),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: IconButton(
                    icon:
                        SvgIconWidget(assetName: 'assets/settings_profile.svg'),
                    onPressed: () => context
                        .read<ProfileScreenCubit>()
                        .showPopupMenu(context),
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                Column(
                  children: [
                    const SizedBox(height: 30),
                    Stack(
                      children: [
                        Center(
                          child: Stack(
                            children: [
                              CircleAvatar(
                                radius: 45,
                                backgroundImage:

                                    //FileImage(File(image.value!.path))
                                    NetworkImage(state.profileData!['avatar'])
                                        as ImageProvider,
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: GestureDetector(
                                  onTap: () async {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => CropSample()),
                                    );
                                  },
                                  child: CircleAvatar(
                                    radius: 15,
                                    backgroundColor:
                                        Color.fromRGBO(242, 242, 242, 1),
                                    child: SvgIconWidget(
                                      assetName: 'assets/edit.svg',
                                      color: Colors.black,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${state.profileData!['first_name']} ${state.profileData!['last_name']}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "${state.profileData!['role']}".capitalizeWords(),
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '152 connections | 04 teams',
                          style: TextStyle(
                            color: AppColors.appButtonColors,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal:
                              28), // Optional padding inside the container
                      decoration: BoxDecoration(
                        color: Color(
                            0xFFFFF3DA), // Background color for the container
                        borderRadius: BorderRadius.circular(
                            12), // Rounded corners for the container
                      ),
                      child: const Text(
                        'Earn +500 coins 🤩', // Text displayed inside the container
                        style: TextStyle(
                            color: Color(0xffFF9E3E),
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    )
                  ],
                ),
                TabBar(
                  isScrollable: false,
                  tabAlignment: TabAlignment.center,
                  onTap: (value) {
                    context.read<ProfileScreenCubit>().changeTab(value);
                  },
                  labelColor: AppColors.appButtonColors,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: AppColors.appButtonColors,
                  tabs: [
                    Tab(text: 'About'),
                    Tab(text: 'Projects'),
                    Tab(text: 'Ideas'),
                    Tab(text: 'Thoughts'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      AboutScreen(),
                      ProjectsScreen(),
                      IdeasScreen(),
                      ThoughtsScreen(),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
      }),
    );
  }
}
