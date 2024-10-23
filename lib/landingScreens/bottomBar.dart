// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/profile/profile.dart';
import 'package:myapp/landingScreens/a_Home.dart';
import 'package:myapp/landingScreens/b_Connection.dart';
import 'package:myapp/landingScreens/c_post.dart';
import 'package:myapp/landingScreens/d_Groups.dart';
import 'package:myapp/landingScreens/e_Messages.dart';
import 'package:myapp/waste/trial.dart';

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
  int _selectedIndex = 0;
  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    const Connection(),
    const Post(),
    const Group(),
// ProfileScreen(),
 // Trial()
    const Message(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color.fromRGBO(228, 228, 228, 0.69),
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
          unselectedItemColor: const Color.fromARGB(255, 120, 120, 120),
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            //will update the icons
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.public), label: "Community"),
            BottomNavigationBarItem(
                icon: Icon(Icons.add_box_outlined), label: "Post"),
            BottomNavigationBarItem(
                icon: Icon(Icons.people_alt_outlined), label: "Groups"),
            BottomNavigationBarItem(
                icon: Icon(Icons.message_outlined), label: "Chats")
          ]),
    );
  }
}
