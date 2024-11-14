// Import necessary packages and modules
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/onBoarding/signUp/create_your_account.dart';
import 'package:myapp/onBoarding/signUp/entreprenuer_signup_details.dart';
import 'package:myapp/onBoarding/signUp/mentor_signup_details.dart';
import 'package:myapp/onBoarding/signUp/more_about_you.dart';
import 'package:myapp/onBoarding/signUp/profile_type.dart';
import 'package:myapp/profile/profile.dart';
import 'package:myapp/landingScreens/a_Home.dart';
import 'package:myapp/onBoarding/login_screen.dart';
import 'package:myapp/onBoarding/signUp/confirmation_screen.dart';
import 'package:myapp/onBoarding/splash_screen.dart';
import 'package:myapp/profile/share_popup.dart';
import 'package:myapp/profile/userView/user_view_profile.dart';
import 'package:myapp/waste/Coming_soon.dart';
import 'package:myapp/waste/check_type.dart';
import 'package:myapp/waste/drop_down.dart';
import 'package:myapp/waste/trial10.dart';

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
  int _selectedIndex = 0;

  // List of widgets to display based on the selected index
  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    // WelcomeScreen(),
    // MentorSignupDetails(),
    // EntreprenuerSignupDetails(),
    // SharePopup(),
    ComingSoon(),
    ComingSoon(),
    ComingSoon(),
  //   MoreAboutYouScreen(),
  //  CustomDropDownWidget()
    ComingSoon() // Home screen widget
    // ProfileScreen(),
    // Profile screen widget
    //LoginScreen(),

    //Trial9()
    // CreateAccountScreen(),
    // // Login screen widget
    //UserViewProfile()
    //  SharePopup()
    //  ConfirmationScreen(), // Confirmation screen widget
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
        
            bottom: 11,
            left: 11,
            right: 11,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(31), // Rounded corners
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4.0, sigmaY:4.0),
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
                      Colors.white.withOpacity(0.65), // Set nav bar background color
                  // String imagePath, String label, int index,  marginLeft, marginRight
                  items: [
                    _buildNavItem(
                        "assets/bottom_icon_feed.svg", "Feed", 0, 0, 0),
                    _buildNavItem(
                        "assets/bottom_icon_globe.svg", "Explore", 1, 0, 0),
                    _buildNavItem(
                        "assets/bottom_icon_add.svg", "Add", 2, 0, 0),
                    _buildNavItem(
                        "assets/bottom_icon_ppl.svg", "Friends", 3, 0, 0),
                    _buildNavItem(
                        "assets/bottom_icon_chat.svg", "", 4, 0, 0),
                  ],
                  //  items: [
                  //   _buildNavItem(
                  //       "assets/bottom_icon_feed.svg", 0, 10, 0),
                  //   _buildNavItem(
                  //       "assets/bottom_icon_globe.svg", 1, 0, 0),
                  //   _buildNavItem(
                  //       "assets/bottom_icon_add.svg", 2, 0, 0),
                  //   _buildNavItem(
                  //       "assets/bottom_icon_ppl.svg", 3, 0, 0),
                  //   _buildNavItem(
                  //       "assets/bottom_icon_chat.svg", 4, 0, 10),
                  // ],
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
                margin: EdgeInsets.fromLTRB(marginLeft, 0, marginRight, 0),
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Color(0xff1070FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min, // Constrain the Row size
                  children: [
                    // Image.asset(
                    //   imagePath,
                    //   color: Colors.white,
                    //   width: 22,
                    //   height: 22,
                    // ),
                    SvgPicture.asset(
                      imagePath,
                      color: Colors.white,
                      width: 22,
                      height: 22,
                    ),
             
                    // Flexible(
                    //   // Wrap text in a Flexible widget to prevent overflow
                    //   child: Text(
                    //     label,
                    //     style: TextStyle(color: Colors.white, fontSize: 12),
                    //     overflow:
                    //         TextOverflow.ellipsis, // Prevent text overflow
                    //   ),
                    // ),
                  ],
                ),
              ),
            )
          : SvgPicture.asset(
              imagePath,
              color: Colors.black,
              width: 22,
              height: 22,
            ),
      label: label,
    );
  }
}
// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart'; // Import the flutter_svg package
// import 'package:myapp/homeScreens/profile/profile.dart';
// import 'package:myapp/landingScreens/a_Home.dart';
// import 'package:myapp/onBoarding/login_screen.dart';
// import 'package:myapp/onBoarding/signUp/confirmation_screen.dart';
// import 'package:myapp/onBoarding/splash_screen.dart';

// class BottomBar extends StatefulWidget {
//   final int index;
//   const BottomBar({
//     super.key,
//     this.index = 4,
//   });

//   @override
//   _BottomBarState createState() => _BottomBarState();
// }

// class _BottomBarState extends State<BottomBar> {
//   // Tracks the currently selected index of the bottom navigation bar
//   int _selectedIndex = 4;

//   // List of widgets to display based on the selected index
//   static final List<Widget> _widgetOptions = <Widget>[
//     const HomePage(),
//     WelcomeScreen(),
//     ProfileScreen(),
//     LoginScreen(),
//     ConfirmationScreen(),
//   ];

//   // Method to update the selected index on item tap
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     _selectedIndex = widget.index;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
//           Center(
//             child: _widgetOptions[_selectedIndex],
//           ),
//           Positioned(
//             bottom: 12,
//             left: 12,
//             right: 12,
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(31),
//               child: BackdropFilter(
//                 filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0),
//                 child: Container(
//                   color: Color(0xff001C45),
//                   child: BottomNavigationBar(
//                     currentIndex: _selectedIndex,
//                     onTap: _onItemTapped,
//                     type: BottomNavigationBarType.fixed,
//                     selectedItemColor: Colors.white,
//                     unselectedItemColor: Colors.white,
//                     showSelectedLabels: false,
//                     showUnselectedLabels: false,
//                     backgroundColor: Color(0xff001C45),
//                     items: [
//                       _buildNavItem("assets/bottom_icon_add.svg", "Feed", 0, 10, 0),
//                       _buildNavItem("assets/bottom_icon_add.svg", "Explore", 1, 0, 0),
//                       _buildNavItem("assets/bottom_icon_add.svg", "Add", 2, 0, 0),
//                       _buildNavItem("assets/bottom_icon_add.svg", "Friends", 3, 0, 0),
//                       _buildNavItem("assets/bottom_icon_add.svg", "", 4, 0, 10),
//                     ],
// items: [
//                       _buildNavItem(
//                           "assets/bottom_icon_feed.svg", "Feed", 0, 0, 0),
//                       _buildNavItem(
//                           "assets/bottom_icon_globe.svg", "Explore", 1, 0, 0),
//                       _buildNavItem(
//                           "assets/bottom_icon_add.svg", "Add", 2, 0, 0),
//                       _buildNavItem(
//                           "assets/bottom_icon_ppl.svg", "Friends", 3, 0, 0),
//                       _buildNavItem(
//                           "assets/bottom_icon_chat.svg", "", 4, 0, 0),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   BottomNavigationBarItem _buildNavItem(String imagePath, String label,
//       int index, double marginLeft, double marginRight) {
//     return BottomNavigationBarItem(
//       icon: _selectedIndex == index
//           ? Center(
//               child: Container(
//                 margin: EdgeInsets.fromLTRB(marginLeft, 0, marginRight, 0),
//                 padding: EdgeInsets.all(6),
//                 decoration: BoxDecoration(
//                   color: Color(0xff1070FF),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.max,
//                   children: [
//                     SvgPicture.asset(
//                       imagePath,
//                       color: Colors.white,
//                       width: 22,
//                       height: 22,
//                     ),
//                     SizedBox(width: 2),
//                     Text(
//                       label,
//                       style: TextStyle(color: Colors.white, fontSize: 12),
//                     ),
//                   ],
//                 ),
//               ),
//             )
//           : SvgPicture.asset(
//               imagePath,
//               color: Colors.white,
//               width: 24,
//               height: 24,
//             ),
//       label: label,
//     );
//   }
// }
