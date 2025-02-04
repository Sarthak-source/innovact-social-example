// ignore_for_file: unused_import, use_build_context_synchronously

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
import 'package:inovact/core/common_widgets/sliver_tab.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/string_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_cubit.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_state.dart';
import 'package:inovact/features/profile/presentation/screens/feedback_page.dart';
import 'package:inovact/features/profile/presentation/screens/other_screen.dart';
import 'package:inovact/features/profile/presentation/screens/self_about.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/shimmer_loader.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class ProfileScreen extends HookWidget {
  final bool isOtherProfile;
  const ProfileScreen({super.key, this.isOtherProfile = false});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 4);

    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, profileScreenState) {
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
          return PopScope(
            canPop: false,
            child: Scaffold(
              floatingActionButton: isOtherProfile
                  ? SizedBox()
                  : FloatingActionButton(
                      onPressed: () {
                        // Add your action here
                        context.read<ProfileScreenCubit>().fetchLeaderboard(context);
                        context.read<ProfileScreenCubit>().fetchActivity(context);
                        Navigator.pushNamed(context, '/leaderboard');
                      },
                      backgroundColor: Colors
                          .transparent, // To make the FAB background invisible
                      elevation: 0,
                      child: Image.asset(
                        'assets/leader_board.png', // Ensure this is the correct path
                        fit: BoxFit.cover,
                      ), // Optional: Removes shadow if needed
                    ),
              body: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    elevation: 0,
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    pinned: true,
                    leading: IconButton(
                        onPressed: () {
                          if (isOtherProfile) {
                            context.read<ProfileCubit>().fetchUserProfile();
                          }
                          Navigator.of(context).pop();
                        },
                        icon: Icon(Icons.arrow_back)),
                    actions: [
                      CoinWidget(
                        iconPath: "assets/profile_coin.svg",
                        label:
                            '${context.read<ProfileCubit>().state.profileData!['user_point']['points']}',
                        onPressed: () {
                          log("Icon pressed!");
                        },
                      ),
                      SizedBox(width: 5),
                      isOtherProfile
                          ? SizedBox()
                          : _buildSettingsButton(
                              context, 'assets/share_profile.svg', () {}),
                      SizedBox(width: 5),
                      isOtherProfile
                          ? SizedBox()
                          : _buildSettingsButton(
                              context, 'assets/settings_profile.svg', () {}),
                      SizedBox(width: 5),
                    ],
                  ),
                  SliverList(
                    delegate: SliverChildListDelegate([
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
                                      backgroundImage: profileScreenState
                                                  .image !=
                                              null
                                          ? FileImage(File(
                                              profileScreenState.image!.path))
                                          : NetworkImage(
                                                  state.profileData!['avatar'])
                                              as ImageProvider,
                                    ),
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: GestureDetector(
                                        onTap: () async {
                                          if (!isOtherProfile) {
                                            context
                                                .read<ProfileScreenCubit>()
                                                .pickImage(context);
                                          }
                                        },
                                        child: isOtherProfile
                                            ? SizedBox()
                                            : CircleAvatar(
                                                radius: 15,
                                                backgroundColor: Color.fromRGBO(
                                                    242, 242, 242, 1),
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
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "${state.profileData!['numOfConnections']} Connections |  ${state.profileData!['teamsJoined']} Teams",
                            style: TextStyle(
                                color: const Color(0xFF3d8bff),
                                fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: isOtherProfile ? 10 : 0),
                          _buildConnectionLogic(state, context),
                          SizedBox(height: isOtherProfile ? 10 : 0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [],
                          ),
                          const SizedBox(height: 10),
                          isOtherProfile
                              ? SizedBox()
                              : Container(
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
                    ]),
                  ),
                  SliverPersistentHeader(
                    delegate: SliverAppBarDelegate(
                      TabBar(
                        onTap: (value) {
                          context.read<ProfileScreenCubit>().changeTab(value);
                        },
                        indicatorSize: TabBarIndicatorSize.tab,
                        tabAlignment: TabAlignment.center,
                        controller: tabController,
                        labelColor: const Color.fromRGBO(15, 111, 255, 1),
                        //unselectedLabelColor: Colors.grey,
                        indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
                        indicatorWeight: 4.0,
                        tabs: const [
                          Tab(text: 'About'),
                          Tab(text: 'Projects'),
                          Tab(text: 'Ideas'),
                          Tab(text: 'Thoughts'),
                        ],
                      ),
                    ),
                    pinned: false,
                  ),
                  SliverFillRemaining(
                    fillOverscroll: true,
                    child: TabBarView(
                      controller: tabController,
                      children: [
                        AboutScreen(
                          isOtherProfile: isOtherProfile,
                        ),
                        ProjectsScreen(
                          isOtherProfile: isOtherProfile,
                        ),
                        IdeasScreen(
                          isOtherProfile: isOtherProfile,
                        ),
                        ThoughtsScreen(
                          isOtherProfile: isOtherProfile,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      });
    });
  }

  Widget _buildSettingsButton(
      BuildContext context, String assetName, void Function()? onTap) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: Color.fromRGBO(242, 242, 242, 1),
      child: SvgIconWidget(
        assetName: assetName,
        onTap: () {
          context.read<ProfileScreenCubit>().showPopupMenu(context);
        },
      ),
    );
  }

  _buildConnectionLogic(ProfileState state, BuildContext context) {
    return isOtherProfile
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              state.profileData!['connections_status'] == 'connected'
                  ? _buildButton(
                      isFilled: false, label: 'Message', onPressed: () {})
                  : SizedBox(),
              SizedBox(
                width:
                    state.profileData!['connections_status'] == 'not connected'
                        ? 0
                        : 10,
              ),
              state.profileData!['connections_status'] == 'connected'
                  ? _buildButton(
                      isFilled: true,
                      label: 'Disconnect',
                      onPressed: () async {
                        context.read<HomeCubit>().removeProjectConnection(
                            state.profileData!['id'], context);
                      })
                  : SizedBox(),
              SizedBox(
                width:
                    state.profileData!['connections_status'] == 'not connected'
                        ? 0
                        : 10,
              ),
              state.profileData!['connections_status'] == 'not connected'
                  ? _buildButton(
                      isFilled: true,
                      label: 'Connect',
                      onPressed: () async {
                        await context
                            .read<HomeCubit>()
                            .connectProject(state.profileData!['id'], context);
                      })
                  : state.profileData!['connections_status'] == 'pending'
                      ? _buildButton(
                          isFilled: true,
                          label: 'Request sent',
                          onPressed: () async {
                            await context.read<HomeCubit>().withdrawConnection(
                                state.profileData!['id'], context);
                          })
                      : SizedBox(),
            ],
          )
        : SizedBox();
  }

  Widget _buildButton(
      {required bool isFilled,
      required void Function()? onPressed,
      required String label}) {
    return ElevatedButton(
        style: ButtonStyle(
            padding:
                WidgetStatePropertyAll(EdgeInsets.only(left: 20, right: 20)),
            backgroundColor: isFilled
                ? WidgetStatePropertyAll(const Color(0xFF0f6fff))
                : WidgetStatePropertyAll(Colors.white),
            shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
                side: BorderSide(color: const Color(0xFF0f6fff))))),
        onPressed: onPressed,
        child: Text(
          label,
          style: TextStyle(
              color: isFilled ? Colors.white : const Color(0xFF0f6fff)),
        ));
  }
}
