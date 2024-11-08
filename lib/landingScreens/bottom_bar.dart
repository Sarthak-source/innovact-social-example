// Import necessary packages and modules
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/profile/profile.dart';
import 'package:myapp/landingScreens/a_Home.dart';
import 'package:myapp/onBoarding/login_screen.dart';
import 'package:myapp/onBoarding/signUp/confirmation_screen.dart';
import 'package:myapp/onBoarding/splash_screen.dart';

class BottomBar extends StatefulWidget {
  final int index;
  const BottomBar({
    super.key,
    this.index = 4,
  });

  @override
  _BottomBarState createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  // Tracks the currently selected index of the bottom navigation bar
  int _selectedIndex = 4;

  // List of widgets to display based on the selected index
  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    WelcomeScreen(), // Home screen widget
    ProfileScreen(), // Profile screen widget
    LoginScreen(), // Login screen widget
    ConfirmationScreen(), // Confirmation screen widget
  ];

  // Method to update the selected index on item tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _selectedIndex=widget.index;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _selectedIndex = widget.index;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Body displays the selected widget from _widgetOptions
      body: Stack(
        children: [
          Center(
            child: _widgetOptions[_selectedIndex],
          ),
          // Positioned widget for the custom BottomNavigationBar
          Positioned(
            bottom: 12,
            left: 12,
            right: 12,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(31), // Rounded corners
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0),
                child: Container(
                  color: Color(0xff001C45), // Bottom nav bar background color
                  child: BottomNavigationBar(
                    currentIndex:
                        _selectedIndex, // Highlight the selected index
                    onTap: _onItemTapped, // Handle taps on items
                    type: BottomNavigationBarType
                        .fixed, // Fixed type to show all items
                    selectedItemColor: Colors.white, // Color for selected item
                    unselectedItemColor:
                        Colors.white, // Color for unselected items
                    showSelectedLabels: false, // Hide selected labels
                    showUnselectedLabels: false, // Hide unselected labels
                    backgroundColor:
                        Color(0xff001C45), // Set nav bar background color
                    // String imagePath, String label, int index,  marginLeft, marginRight
                    items: [
                      _buildNavItem("assets/icon2.png", "Feed", 0, 10, 0),
                      _buildNavItem("assets/Icon3.png", "Explore", 1, 0, 0),
                      _buildNavItem("assets/Icon1.png", "Add", 2, 0, 0),
                      _buildNavItem("assets/icon4.png", "Friends", 3, 0, 0),
                      _buildNavItem("assets/Dialog.png", "", 4, 0, 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Custom method to create a BottomNavigationBarItem with a custom design
  BottomNavigationBarItem _buildNavItem(String imagePath, String label,
      int index, double marginLeft, double marginRight) {
    return BottomNavigationBarItem(
      icon: _selectedIndex == index
          ? Center(
              child: Container(
                // Apply margin based on parameters
                margin: EdgeInsets.fromLTRB(marginLeft, 0, marginRight, 0),
                padding: EdgeInsets.all(6), // Padding around icon and label
                decoration: BoxDecoration(
                  color:
                      Color(0xff1070FF), // Background color for selected item
                  borderRadius: BorderRadius.circular(20), // Rounded corners
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    // Display the icon with custom color
                    Image.asset(
                      imagePath,
                      color: Colors.white,
                      width: 22,
                      height: 22,
                    ),
                    SizedBox(width: 2), // Space between icon and label
                    // Label text with custom styling
                    Text(
                      label,
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            )
          : Image.asset(
              imagePath,
              color: Colors.white, // Color for unselected icon
              width: 24,
              height: 24,
            ),
      label: label, // Label for the item
    );
  }
}
