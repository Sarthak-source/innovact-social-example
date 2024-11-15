// ignore_for_file: unused_import

import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/landingScreens/a_Home.dart';
import 'package:myapp/models/userModel.dart';
import 'package:myapp/profile/feedback_page.dart';
import 'package:myapp/profile/selfView/self_about.dart';
import 'package:myapp/profile/userView/user_view_profile.dart';
import 'package:myapp/services/apiServices/userServices.dart';

import '../onBoarding/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = '';
  String userBio = '';
  String avatarUrl = '';
  String organization = '';
  int points = 0;

  late UserModel user;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    try {
      final response = await UserServices.fetchCurrentUser();
      if (response.statusCode == 200) {
        final Map<String, dynamic> userData = jsonDecode(response.body);

        // Create an instance of User from the JSON data
        user = UserModel.fromJson(userData);

        setState(() {
          userName = '${user.firstName} ${user.lastName}';
          userBio = user.bio;
          avatarUrl = user.avatar;
          organization = user.organization;
          points = user.points;
        });
      } else {
        throw Exception('Failed to load user data');
      }
    } catch (e) {
      print('Error fetching user data: $e');
      // Optionally show a SnackBar or alert to inform the user of the error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to load profile data")),
      );
    }
  }

  void _showInviteDialog(BuildContext context) {
    showDialog(
      barrierDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
          child: Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  IconButton(
                    // icon: SvgPicture.asset(
                    //   "assets/profileIcons/coin_chest.svg",
                    // ),
                    icon: Image.asset('assets/profileIcons/coin_chest.png'),
                    onPressed: () {}, // Placeholder for notification action
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Invite friends,\nEarn +500 coins',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Refer your friends using a unique invite link and earn points on every successful invitation!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xff1070FF)),
                      color: Color(0xffEBF3FF),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: Text(
                            'https://api.inovact.in/referral?e=...',
                            style: TextStyle(
                                fontSize: 14, color: Color(0xff1070FF)),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Clipboard.setData(ClipboardData(
                                text: 'https://api.inovact.in/referral?e=...'));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text("Link copied to clipboard")),
                            );
                          },
                          child: Text(
                            'Copy',
                            style: TextStyle(
                              color: Color(0xff006FFF),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  final ImagePicker _picker = ImagePicker();
  XFile? _image;

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = pickedFile;
      });
    }
  }

  int coins = 110;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/back_icon.svg', // Replace with your SVG path
            ),
            onPressed: () => Navigator.pop(context),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          //title: const Text('Profile', style: TextStyle(color: Colors.black)),
          actions: [
            // Container(
            //   height: 20,
            //   margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            //   decoration: BoxDecoration(
            //     color: const Color(0xffFFE65B),
            //     borderRadius: BorderRadius.circular(40),
            //   ),
            //   child: Row(
            //     children: [
            //       IconButton(
            //         icon: Image.asset(
            //           "assets/profileIcons/coin.png",
            //         ),
            //         onPressed: () {}, // Placeholder for notification action
            //       ),
            //       Container(padding: EdgeInsets.all(3), child: Text('$coins')),
            //     ],
            //   ),
            // ),
            // Stack(
            //   children: [
            //     Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       crossAxisAlignment: CrossAxisAlignment.center,
            //       children: [
            //         Container(
            //           margin: EdgeInsets.fromLTRB(0, 5, 5, 0),
            //           height: 40,
            //           width: 80,
            //           decoration: BoxDecoration(
            //             color: const Color(0xffFFE65B),
            //             borderRadius: BorderRadius.circular(40),
            //           ),
            //           padding: EdgeInsets.all(3),
            //           child: Text("hi"),
            //         ),
            //       ],
            //     ),
            //     Positioned(
            //       child: Container(
            //         child: Image.asset(
            //           "assets/profileIcons/tempcoin.png",
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(0, 0, 5, 0),
                    child: Image.asset(
                      "assets/profileIcons/tempcoin.png",
                    ),
                  ),
                ),
                Container(
                  height: 35,
                  width: 32,
                  margin: const EdgeInsets.fromLTRB(0, 0, 5, 0),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: SvgPicture.asset(
                      "assets/profileIcons/share.svg",
                    ),
                    iconSize: 18,
                    onPressed: () => _showInviteDialog(
                        context), // Placeholder for notification action
                  ),
                ),
              ],
            ),
            ClipRRect(
              child: Container(
                height: 35,
                width: 32,
                margin: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle),
                child: IconButton(
                  icon: SvgPicture.asset(
                    "assets/profileIcons/settings.svg",
                  ),
                  onPressed: () => _showPopupMenu(
                      context), // Placeholder for notification action
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              child: Column(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Stack(
                    children: [
                      Center(
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 53,
                              backgroundImage: avatarUrl.isNotEmpty
                                  ? NetworkImage(avatarUrl)
                                  : AssetImage('assets/default_avatar.png')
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
                                  child: Icon(
                                    Icons.edit_outlined,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Positioned(
                      //   top: 0,
                      //   right: -90,
                      //   child: Container(
                      //     padding: const EdgeInsets.all(8),
                      //     decoration: BoxDecoration(
                      //       color: Color(0xffFFF3DA),
                      //       borderRadius: BorderRadius.circular(20),
                      //     ),
                      //     child: Row(
                      //       children: [
                      //         const Icon(Icons.monetization_on,
                      //             color: Colors.white),
                      //         const SizedBox(width: 5),
                      //         Text(
                      //           '$coins',
                      //           style: const TextStyle(color: Colors.white),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 10,
                      ),
                      Center(
                        child: Text(
                          userName.isNotEmpty ? userName : 'Loading...',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 6,
                      ),
                      Container(
                        child: SvgPicture.asset(
                          "assets/profileIcons/blue_tick.svg",
                        ),
                      ),
                    ],
                  ),
                  const Text(
                    'Entrepreneur',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '152 connections | 04 teams',
                        style: TextStyle(
                            color: Color(0xff3E8BFF),
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        coins += 500; // Increase coins by 500 when clicked
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(161, 28),
                      backgroundColor: Color(0xffFFF3DA),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Earn +500 coins',
                      style: TextStyle(color: Color(0xffFF9E3E)),
                    ),
                  ),
                ],
              ),
            ),
            TabBar(
              isScrollable: false,
              labelColor: Color(0xff0047AF),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xff0F6FFF),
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
                  AboutScreen(
                    user: user,
                  ),
                  _ProjectsScreen(),
                  _IdeasScreen(),
                  _ThoughtsScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPopupMenu(BuildContext context) async {
    final result = await showMenu(
      constraints: BoxConstraints(
          maxWidth: double.infinity, minWidth: 209, maxHeight: double.infinity),
      context: context,
      position: RelativeRect.fromLTRB(100, 90, 20, 0),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(9), // Circular border
        side: BorderSide(color: Color(0xffEAEAEA), style: BorderStyle.solid),
      ),
      items: [
        PopupMenuItem(
          value: 'deactivate',
          child: Text(
            'De-activate account',
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff474747),
                fontWeight: FontWeight.normal),
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Text(
            'Delete account',
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff474747),
                fontWeight: FontWeight.normal),
          ),
        ),
        PopupMenuItem(
          value: 'feedback',
          child: Text(
            'Send feedback',
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff474747),
                fontWeight: FontWeight.normal),
          ),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Text(
            'Logout',
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff474747),
                fontWeight: FontWeight.normal),
          ),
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
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FeedbackPage()),
      );
    } else if (result == 'logout') {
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Deactivate Account")),
      body: Center(child: Text("Deactivate Account Page")),
    );
  }
}

class DeleteAccountPage extends StatelessWidget {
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
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => LoginScreen()),
          (Route<dynamic> route) =>
              false, // This condition removes all previous routes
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
