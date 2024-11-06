// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/profile/profile.dart';
import 'package:myapp/landingScreens/a_Home.dart';
import 'package:myapp/landingScreens/b_Connection.dart';
import 'package:myapp/landingScreens/c_post.dart';
import 'package:myapp/landingScreens/d_Groups.dart';
import 'package:myapp/landingScreens/e_Messages.dart';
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
  int _selectedIndex = 3;
  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    EntreprenuerSignupDetails(),
    //   const Connection(),
    //   const Post(),
    //  const Group(),
    CreateAccountScreen(),

// ProfileScreen(),
    // Trial2(),
    WelcomeScreen(),
   // CreateAccountScreen1()
   ProfileSelectionPage()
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
      body: Center(
        child: _widgetOptions[_selectedIndex],
      ),
      bottomNavigationBar: Container(
        color: null,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(31)
          
        ),
        margin: EdgeInsets.all(10),
        child: BottomNavigationBar(
            backgroundColor: const Color.fromRGBO(228, 228, 228, 0.69),
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
            unselectedItemColor: const Color.fromARGB(255, 62, 62, 62),
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            items: [
              //will update the icons
              // BottomNavigationBarItem(
              //     icon: ImageIcon(
              //       AssetImage("assets/icon2.png"),
              //     ),
              //     label: 'Home'),
              // BottomNavigationBarItem(
              //     icon: ImageIcon(
              //       AssetImage("assets/Icon3.png"),
              //     ),
              //     label: 'Home'),
              // BottomNavigationBarItem(
              //     icon: ImageIcon(
              //       AssetImage("assets/Icon1.png"),
              //     ),
              //     label: 'Home'),
              // BottomNavigationBarItem(
              //     icon: ImageIcon(
              //       AssetImage("assets/Dialog.png"),
              //     ),
              //     label: 'Home'),
              // BottomNavigationBarItem(
              //     icon: ImageIcon(
              //       AssetImage("assets/Menu 8.png"),
              //     ),
              //     label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Community"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.public), label: "Community"),
        
              BottomNavigationBarItem(
                  icon: Icon(Icons.add_box_outlined), label: "Post"),
              BottomNavigationBarItem(
                  icon: ImageIcon(
                    AssetImage("assets/Users Group Rounded.png"),
                  ),
                  label: 'Home'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.people_alt_outlined), label: "Groups"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.message_outlined), label: "Chats")
            ]),
      ),
    );
  }
}
