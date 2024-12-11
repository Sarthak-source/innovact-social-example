// ignore_for_file: unused_import

import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/string_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
import 'package:inovact/features/profile/presentation/screens/feedback_page.dart';
import 'package:inovact/features/profile/presentation/screens/self_about.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';

class ProfileScreen extends HookWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ImagePicker _picker = ImagePicker();
    final image = useState<XFile?>(null);
    final coins = useState<int>(110); // Initial coins count

    Future<void> _pickImage() async {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        image.value = pickedFile;
      }
    }

    return DefaultTabController(
      length: 4,
      child: BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
        if (state.profileData == null) {
          context.read<ProfileCubit>().fetchUserProfile();
        }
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
                  print("Icon pressed!");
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
                  onPressed: () => _showPopupMenu(context),
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(242, 242, 242, 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: IconButton(
                  icon: SvgIconWidget(assetName: 'assets/settings_profile.svg'),
                  onPressed: () => _showPopupMenu(context),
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
                              backgroundImage: image.value != null
                                  ? FileImage(File(image.value!.path))
                                  : NetworkImage(state.profileData!['avatar'])
                                      as ImageProvider,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: _pickImage,
                                child: CircleAvatar(
                                    radius: 15,
                                    backgroundColor:
                                        Color.fromRGBO(242, 242, 242, 1),
                                    child: SvgIconWidget(
                                      assetName: 'assets/edit.svg',
                                      color: Colors.black,
                                      size: 20,
                                    )),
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
                    _ProjectsScreen(),
                    _IdeasScreen(),
                    _ThoughtsScreen(),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _showPopupMenu(BuildContext context) async {
    final result = await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(100, 80, 0, 0),
      items: [
        PopupMenuItem(
          value: 'deactivate',
          child: Text('De-activate account'),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Text('Delete account'),
        ),
        PopupMenuItem(
          value: 'feedback',
          child: Text('Send feedback'),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Text('Logout'),
        ),
      ],
      elevation: 8.0,
    );

    // Navigate to the respective pages based on the selection
    if (result == 'deactivate') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DeactivateAccountPage()),
      );
    } else if (result == 'delete') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DeleteAccountPage()),
      );
    } else if (result == 'feedback') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FeedbackPage()),
      );
    } else if (result == 'logout') {
      if (!context.mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => LogoutPage()),
      );
    }
  }
}

// About Screen Widget

// Placeholder for Projects Screen
class _ProjectsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Projects Screen',
        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
      ),
    );
  }
}

// Placeholder for Ideas Screen
class _IdeasScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Ideas Screen',
        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
      ),
    );
  }
}

// Placeholder for Thoughts Screen
class _ThoughtsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Thoughts Screen',
        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
      ),
    );
  }
}

// Dummy pages for each menu item (replace with actual pages)
class DeactivateAccountPage extends StatelessWidget {
  const DeactivateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Deactivate Account")),
      body: Center(child: Text("Deactivate Account Page")),
    );
  }
}

class DeleteAccountPage extends StatelessWidget {
  const DeleteAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Delete Account")),
      body: Center(child: Text("Delete Account Page")),
    );
  }
}

class LogoutPage extends StatelessWidget {
  const LogoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    _logoutAndRedirect(context);
    return Scaffold(
      appBar: AppBar(title: Text("Logout")),
      body: Center(child: Text("Logging out... Please wait.")),
    );
  }

  Future<void> _logoutAndRedirect(BuildContext context) async {
    try {
      await FirebaseAuth.instance.signOut();
      await Future.delayed(Duration(seconds: 1));
      if (context.mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => LoginView()),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error logging out. Please try again.")),
        );
      }
    }
  }
}
