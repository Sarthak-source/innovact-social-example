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

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, profileScreenState) {
            if (state.isLoading) {
              return _buildLoadingScreen();
            }

            if (state.profileData == null) {
              return _buildErrorScreen();
            }

            return Scaffold(
              appBar: _buildAppBar(context, state),
              floatingActionButton: _buildFloatingActionButton(context),
              body: NestedScrollView(
                headerSliverBuilder: (context, innerBoxIsScrolled) {
                  return [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          children: [
                            const SizedBox(height: 30),
                            _buildProfileImage(
                                context, state, profileScreenState),
                            const SizedBox(height: 10),
                            _buildProfileInfo(state),
                            const SizedBox(height: 10),
                            _buildConnectionStats(state),
                            const SizedBox(height: 10),
                            if (isOtherProfile)
                              _buildConnectionActions(state, context),
                            if (!isOtherProfile) _buildCoinsBanner(),
                          ],
                        ),
                      ),
                    ),
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: _SliverAppBarDelegate(
                        TabBar(
                          controller: tabController,
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          labelColor: const Color(0xFF0f6fff),
                          indicatorColor: const Color(0xFF0f6fff),
                          indicatorWeight: 4.0,
                          tabs: const [
                            Tab(text: 'About'),
                            Tab(text: 'Projects'),
                            Tab(text: 'Ideas'),
                            Tab(text: 'Thoughts'),
                          ],
                        ),
                      ),
                    ),
                  ];
                },
                body: TabBarView(
                  controller: tabController,
                  children: [
                    AboutScreen(isOtherProfile: isOtherProfile),
                    ProjectsScreen(isOtherProfile: isOtherProfile),
                    IdeasScreen(isOtherProfile: isOtherProfile),
                    ThoughtsScreen(isOtherProfile: isOtherProfile),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLoadingScreen() {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator.adaptive()),
    );
  }

  Widget _buildErrorScreen() {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Text('Something went wrong')),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, ProfileState state) {
    return AppBar(
      backgroundColor: Colors.white,
      shadowColor: Colors.white,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      leading: IconButton(
        onPressed: () {
          if (isOtherProfile) {
            context.read<ProfileCubit>().fetchUserProfile();
          }
          Navigator.of(context).pop();
        },
        icon: const Icon(
          Icons.arrow_back,
          color: Colors.black,
        ),
      ),
      actions: [
        CoinWidget(
          iconPath: "assets/profile_coin.svg",
          label: '${state.profileData!['user_point']['points']}',
          onPressed: () {},
        ),
        const SizedBox(
          width: 10,
        ),
        _buildActionButton(context, 'assets/share_profile.svg'),
        const SizedBox(
          width: 10,
        ),
        if (!isOtherProfile) ...[
          _buildActionButton(context, 'assets/settings_profile.svg'),
          const SizedBox(width: 5),
        ],
        const SizedBox(
          width: 15,
        )
      ],
    );
  }

  Widget _buildActionButton(BuildContext context, String assetName) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: const Color(0xFFF2F2F2),
      child: SvgIconWidget(
        assetName: assetName,
        onTap: () => context.read<ProfileScreenCubit>().showPopupMenu(context),
      ),
    );
  }

  Widget? _buildFloatingActionButton(BuildContext context) {
    if (isOtherProfile) return null;

    return FloatingActionButton(
      onPressed: () {
        context.read<ProfileScreenCubit>().fetchLeaderboard(context);
        context.read<ProfileScreenCubit>().fetchActivity(context);
        Navigator.pushNamed(context, '/leaderboard');
      },
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Image.asset('assets/leader_board.png', fit: BoxFit.cover),
    );
  }

  Widget _buildProfileImage(BuildContext context, ProfileState state,
      ProfileScreenState profileScreenState) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 45,
          backgroundImage: profileScreenState.image != null
              ? FileImage(File(profileScreenState.image!.path))
              : NetworkImage(state.profileData!['avatar']) as ImageProvider,
        ),
        if (!isOtherProfile)
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: () =>
                  context.read<ProfileScreenCubit>().pickImage(context),
              child: CircleAvatar(
                radius: 15,
                backgroundColor: const Color(0xFFF2F2F2),
                child: SvgIconWidget(
                  assetName: 'assets/edit.svg',
                  color: Colors.black,
                  size: 20,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProfileInfo(ProfileState state) {
    return Column(
      children: [
        Text(
          '${state.profileData!['first_name']} ${state.profileData!['last_name']}',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
        ),
        Text(
          "${state.profileData!['role']}".capitalizeWords(),
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildConnectionStats(ProfileState state) {
    return Text(
      "${state.profileData!['numOfConnections']} Connections | ${state.profileData!['teamsJoined']} Teams",
      style: const TextStyle(
        color: Color(0xFF3d8bff),
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildConnectionActions(ProfileState state, BuildContext context) {
    if (!isOtherProfile) return const SizedBox();

    final connectionStatus = state.profileData!['connections_status'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (connectionStatus == 'connected') ...[
          _buildButton(false, 'Message', () {}),
          const SizedBox(width: 10),
          _buildButton(true, 'Disconnect', () {
            context
                .read<HomeCubit>()
                .removeProjectConnection(state.profileData!['id'], context);
          }),
        ] else if (connectionStatus == 'not connected')
          _buildButton(true, 'Connect', () {
            context
                .read<HomeCubit>()
                .connectProject(state.profileData!['id'], context);
          })
        else if (connectionStatus == 'pending')
          _buildButton(true, 'Request sent', () {
            context
                .read<HomeCubit>()
                .withdrawConnection(state.profileData!['id'], context);
          }),
      ],
    );
  }

  Widget _buildButton(bool isFilled, String label, VoidCallback onPressed) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: isFilled ? const Color(0xFF0f6fff) : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7),
          side: const BorderSide(color: Color(0xFF0f6fff)),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(
          color: isFilled ? Colors.white : const Color(0xFF0f6fff),
        ),
      ),
    );
  }

  Widget _buildCoinsBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3DA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Text(
        'Earn +500 coins 🤩',
        style: TextStyle(
          color: Color(0xffFF9E3E),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _SliverAppBarDelegate(this.tabBar);

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: tabBar,
    );
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}
