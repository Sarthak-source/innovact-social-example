// ignore_for_file: unused_import

import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/profile/profile.dart';
import 'package:myapp/landingScreens/a_Home.dart';
import 'package:myapp/landingScreens/b_Connection.dart';
import 'package:myapp/landingScreens/c_post.dart';
import 'package:myapp/landingScreens/d_Groups.dart';
import 'package:myapp/landingScreens/e_Messages.dart';
import 'package:myapp/onBoarding/login_screen.dart';
import 'package:myapp/onBoarding/signUp/confirmation_screen.dart';
import 'package:myapp/onBoarding/signUp/create_your_account.dart';
import 'package:myapp/onBoarding/signUp/entreprenuer_signup_details.dart';
import 'package:myapp/onBoarding/splash_screen.dart';

import 'package:myapp/waste/trial.dart';
import 'package:myapp/waste/trial2.dart';
import 'package:myapp/waste/trial3.dart';
import 'package:myapp/waste/trial9.dart';

// import 'package:myapp/Landing_screens/_2_Connection.dart';
// import 'package:myapp/Landing_screens/3_posts.dart';
// import 'package:myapp/Landing_screens/4_Groups.dart';
// import 'package:myapp/Landing_screens/5_Messages.dart';
// import 'package:myapp/Landing_screens/_1_home.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  _BottomBarState createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 2;
  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    //EntreprenuerSignupDetails(),
    //   const Connection(),
    //   const Post(),
    //  const Group(),
    CreateAccountScreen(),

    ProfileScreen(),
    // Trial2(),
    WelcomeScreen(),
    // CreateAccountScreen1()
    // ProfileSelectionPage(),
    LoginScreen()
    // ConfirmationScreen(),
    //const Message(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(children: [
        Center(
          child: _widgetOptions[_selectedIndex],
        ),
        Positioned(
          bottom: 12,
          left: 12,
          right: 12,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(31), // Rounded corners
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0),
              child: Container(
                // padding: EdgeInsets.all(10),
                color: Color(0xffE0E0E0).withOpacity(0.2),
                child: BottomNavigationBar(
                  currentIndex: _selectedIndex,
                  onTap: _onItemTapped,
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: const Color.fromARGB(255, 255, 255, 255),
                  unselectedItemColor: Colors.black,
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  backgroundColor: Color(0xffE0E0E0).withOpacity(0.2),
                  // items: [
                  //   _buildNavItem("assets/icon2.png", "Feed", 0,10),
                  //   _buildNavItem("assets/Icon3.png", "Explore", 1,0),
                  //   _buildNavItem("assets/Icon1.png", "Add", 2,0),
                  //   _buildNavItem("assets/icon4.png", "Friends", 3,0),
                  //   _buildNavItem("assets/Dialog.png", "Messages", 4,10),
                  // ],
                  items: [
                    _buildNavItem("assets/icon2.png", "a ", 0, 10),
                    _buildNavItem("assets/Icon3.png", " a", 1, 0),
                    _buildNavItem("assets/Icon1.png", "a ", 2, 0),
                    _buildNavItem("assets/icon4.png", " a", 3, 0),
                    _buildNavItem("assets/Dialog.png", "a ", 4, 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ]),
      // bottomNavigationBar:
      //     // Container(

      //     //   decoration: BoxDecoration(borderRadius: BorderRadius.circular(31), color: Color.fromRGBO(228, 228, 228, 0.69)),
      //     //   margin: EdgeInsets.all(10),
      //     //   child: BottomNavigationBar(
      //     //       backgroundColor:  null,
      //     //       currentIndex: _selectedIndex,
      //     //       onTap: _onItemTapped,
      //     //       selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
      //     //       unselectedItemColor: const Color.fromARGB(255, 62, 62, 62),
      //     //       type: BottomNavigationBarType.fixed,
      //     //       showSelectedLabels: true,
      //     //       showUnselectedLabels: false,
      //     //       items: [
      //     //         //will update the icons
      //     //         BottomNavigationBarItem(
      //     //             icon:

      //     //             label: 'Feed'),
      //     //         BottomNavigationBarItem(
      //     //             icon: ImageIcon(
      //     //               AssetImage("assets/Icon3.png"),
      //     //             ),
      //     //             label: 'Home'),
      //     //         BottomNavigationBarItem(
      //     //             icon: ImageIcon(
      //     //               AssetImage("assets/Icon1.png"),
      //     //             ),
      //     //             label: 'Home'),
      //     //         BottomNavigationBarItem(
      //     //             icon: ImageIcon(
      //     //               AssetImage("assets/Dialog.png"),
      //     //             ),
      //     //             label: 'Home'),
      //     //         // BottomNavigationBarItem(
      //     //         //     icon: ImageIcon(
      //     //         //       AssetImage("assets/Menu 8.png"),
      //     //         //     ),
      //     //         //     label: 'Home'),
      //     //         // BottomNavigationBarItem(
      //     //         //     icon: Icon(Icons.home), label: "Community"),
      //     //

      //     //
      //     //       ]),
      //     // ),

      //     Positioned(
      //         bottom: 12,
      //         left: 12,
      //         right: 12,
      //       child: ClipRRect(
      //         borderRadius: BorderRadius.circular(31), // Rounded corners
      //         child: Container(
      //          // padding: EdgeInsets.all(10),
      //          // color: Color(0xffE0E0E0).withOpacity(0.1),
      //           child: BottomNavigationBar(
      //             currentIndex: _selectedIndex,
      //             onTap: _onItemTapped,
      //             type: BottomNavigationBarType.fixed,
      //             selectedItemColor: const Color.fromARGB(255, 255, 255, 255),
      //             unselectedItemColor: Colors.black,
      //             showSelectedLabels: false,
      //             showUnselectedLabels: false,
      //             backgroundColor: Color(0xffE0E0E0).withOpacity(0.1),
      //             items: [
      //               _buildNavItem("assets/icon2.png", "Feed", 0),
      //               _buildNavItem("assets/Icon3.png", "Explore", 1),
      //               _buildNavItem("assets/Icon1.png", "Add", 2),
      //               _buildNavItem("assets/icon4.png", "Friends", 3),
      //               _buildNavItem("assets/Dialog.png", "Messages", 4),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),
    );
  }

  BottomNavigationBarItem _buildNavItem(
      String imagePath, String label, int index, double margin) {
    return BottomNavigationBarItem(
        icon: _selectedIndex == index
            ? Container(
                margin: EdgeInsets.fromLTRB(margin, 0, margin, 0),
                //   constraints: BoxConstraints(minWidth: 150),

                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xff1070FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  //  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      imagePath,
                      color: Colors.white,
                      width: 24,
                      height: 24,
                    ),
                    SizedBox(width: 4),
                    Text(label, style: TextStyle(color: Colors.white)),
                  ],
                ),
              )
            : Image.asset(
                imagePath,
                color: Colors.black,
                width: 24,
                height: 24,
              ),
        label: label);
  }
}
