// import 'dart:ui'; // For ImageFilter (blur effect)

// import 'package:flutter/material.dart';
// import 'package:inovact/features/auth/presentation/screens/confirmation_screen.dart';
// import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
// import 'package:inovact/features/home/presentation/screens/home_feed_screen.dart';
// import 'package:inovact/features/on_boarding/presentation/screens/splash_screen.dart';
// import 'package:inovact/features/profile/presentation/screens/profile.dart';

// class BottomBar extends StatefulWidget {
//   const BottomBar({super.key});

//   @override
//   _BottomBarState createState() => _BottomBarState();
// }

// class _BottomBarState extends State<BottomBar> {
//   int _selectedIndex = 4; // Initially selected index for the bottom navigation
//   static final List<Widget> _widgetOptions = <Widget>[
//      HomePage(),
//     ProfileScreen(),
//     WelcomeScreen(),
//     LoginScreen(),
//     ConfirmationScreen(),
//   ];

//   // Function to handle bottom navigation item tap
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(children: [
//         Center(
//           child: _widgetOptions[_selectedIndex], // Show the corresponding screen based on selected index
//         ),
//         Positioned(
//           bottom: 12,
//           left: 12,
//           right: 12,
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(31), // Rounded corners for bottom navigation
//             child: BackdropFilter(
//               filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0), // Blur effect on the background
//               child: Container(
//                 color: Color(0xff001C45),
//                 child: BottomNavigationBar(
//                   currentIndex: _selectedIndex,
//                   onTap: _onItemTapped, // Change selected index on tap
//                   type: BottomNavigationBarType.fixed,
//                   selectedItemColor: Colors.white,
//                   unselectedItemColor: Colors.white,
//                   showSelectedLabels: false,
//                   showUnselectedLabels: false,
//                   backgroundColor: Color(0xff001C45),
//                   items: [
//                     _buildHomeContainer(),
//                     _buildConnectionContainer(),
//                     _buildAddContainer(),
//                     _buildGroupsContainer(),
//                     _buildMessagesContainer(),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ]),
//     );
//   }

//   // Build the "Home" navigation item container separately
//   BottomNavigationBarItem _buildHomeContainer() {
//     return BottomNavigationBarItem(
//       icon: _selectedIndex == 0
//           ? _buildSelectedContainer("assets/icon2.png", "Feed", 150) // Adjust width for "Feed"
//           : _buildUnselectedContainer("assets/icon2.png"),
//       label: "Feed",
//     );
//   }

//   // Build the "Connection" navigation item container separately
//   BottomNavigationBarItem _buildConnectionContainer() {
//     return BottomNavigationBarItem(
//       icon: _selectedIndex == 1
//           ? _buildSelectedContainer("assets/Icon3.png", "Connection", 130) // Adjust width for "Connection"
//           : _buildUnselectedContainer("assets/Icon3.png"),
//       label: "Connection",
//     );
//   }

//   // Build the "Add" navigation item container separately
//   BottomNavigationBarItem _buildAddContainer() {
//     return BottomNavigationBarItem(
//       icon: _selectedIndex == 2
//           ? _buildSelectedContainer("assets/Icon1.png", "Add", 100) // Adjust width for "Add"
//           : _buildUnselectedContainer("assets/Icon1.png"),
//       label: "Add",
//     );
//   }

//   // Build the "Groups" navigation item container separately
//   BottomNavigationBarItem _buildGroupsContainer() {
//     return BottomNavigationBarItem(
//       icon: _selectedIndex == 3
//           ? _buildSelectedContainer("assets/icon4.png", "Groups", 120) // Adjust width for "Groups"
//           : _buildUnselectedContainer("assets/icon4.png"),
//       label: "Groups",
//     );
//   }

//   // Build the "Messages" navigation item container separately
//   BottomNavigationBarItem _buildMessagesContainer() {
//     return BottomNavigationBarItem(
//       icon: _selectedIndex == 4
//           ? _buildSelectedContainer("assets/Dialog.png", "Messages", 140) // Adjust width for "Messages"
//           : _buildUnselectedContainer("assets/Dialog.png"),
//       label: "Messages",
//     );
//   }

//   // Widget for the selected icon with label, blue background, and custom width
//   Widget _buildSelectedContainer(String imagePath, String label, double width) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 6),
//       padding: EdgeInsets.all(6),
//       constraints: BoxConstraints(maxWidth: width), // Apply custom width for each item
//       decoration: BoxDecoration(
//         color: AppColors.appButtonColors,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         children: [
//           Image.asset(
//             imagePath,
//             color: Colors.white,
//             width: 22,
//             height: 22,
//           ),
//           SizedBox(width: 2),
//           Text(
//             label,
//             style: TextStyle(color: Colors.white, fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget for the unselected icon (no background, just icon)
//   Widget _buildUnselectedContainer(String imagePath) {
//     return Image.asset(
//       imagePath,
//       color: Colors.white,
//       width: 24,
//       height: 24,
//     );
//   }
// }



// // // ignore_for_file: unused_import

// // import 'dart:ui'; // For ImageFilter (blur effect)
// // import 'package:flutter/material.dart';
// // import 'package:inovact/homeScreens/profile/profile.dart';
// // import 'package:inovact/landingScreens/a_Home.dart';
// // import 'package:inovact/landingScreens/b_Connection.dart';
// // import 'package:inovact/landingScreens/c_post.dart';
// // import 'package:inovact/landingScreens/d_Groups.dart';
// // import 'package:inovact/landingScreens/e_Messages.dart';
// // import 'package:inovact/onBoarding/login_screen.dart';
// // import 'package:inovact/onBoarding/signUp/confirmation_screen.dart';
// // import 'package:inovact/onBoarding/signUp/create_your_account.dart';
// // import 'package:inovact/onBoarding/signUp/entreprenuer_signup_details.dart';
// // import 'package:inovact/onBoarding/splash_screen.dart';
// // import 'package:inovact/waste/trial.dart';
// // import 'package:inovact/waste/trial2.dart';
// // import 'package:inovact/waste/trial3.dart';
// // import 'package:inovact/waste/trial9.dart';

// // class BottomBar extends StatefulWidget {
// //   const BottomBar({super.key});

// //   @override
// //   _BottomBarState createState() => _BottomBarState();
// // }

// // class _BottomBarState extends State<BottomBar> {
// //   int _selectedIndex = 4; // Initially selected index for the bottom navigation
// //   static final List<Widget> _widgetOptions = <Widget>[
// //     const HomePage(),
// //     ProfileScreen(),
// //     WelcomeScreen(),
// //     LoginScreen(),
// //     ConfirmationScreen(),
// //   ];

// //   // Function to handle bottom navigation item tap
// //   void _onItemTapped(int index) {
// //     setState(() {
// //       _selectedIndex = index;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: Stack(children: [
// //         Center(
// //           child: _widgetOptions[_selectedIndex], // Show the corresponding screen based on selected index
// //         ),
// //         Positioned(
// //           bottom: 12,
// //           left: 12,
// //           right: 12,
// //           child: ClipRRect(
// //             borderRadius: BorderRadius.circular(31), // Rounded corners for bottom navigation
// //             child: BackdropFilter(
// //               filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0), // Blur effect on the background
// //               child: Container(
// //                 color: Color(0xff001C45),
// //                 child: BottomNavigationBar(
// //                   currentIndex: _selectedIndex,
// //                   onTap: _onItemTapped, // Change selected index on tap
// //                   type: BottomNavigationBarType.fixed,
// //                   selectedItemColor: Colors.white,
// //                   unselectedItemColor: Colors.white,
// //                   showSelectedLabels: false,
// //                   showUnselectedLabels: false,
// //                   backgroundColor: Color(0xff001C45),
// //                   items: [
// //                     _buildHomeNavItem(),
// //                     _buildConnectionNavItem(),
// //                     _buildAddNavItem(),
// //                     _buildGroupsNavItem(),
// //                     _buildMessagesNavItem(),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ),
// //       ]),
// //     );
// //   }

// //   // Build the "Home" navigation item separately
// //   BottomNavigationBarItem _buildHomeNavItem() {
// //     return BottomNavigationBarItem(
// //       icon: _selectedIndex == 0
// //           ? _selectedNavIcon("assets/icon2.png", "Feed")
// //           : _unselectedNavIcon("assets/icon2.png"),
// //       label: "Feed",
// //     );
// //   }

// //   // Build the "Connection" navigation item separately
// //   BottomNavigationBarItem _buildConnectionNavItem() {
// //     return BottomNavigationBarItem(
// //       icon: _selectedIndex == 1
// //           ? _selectedNavIcon("assets/Icon3.png", "Connection")
// //           : _unselectedNavIcon("assets/Icon3.png"),
// //       label: " ",
// //     );
// //   }

// //   // Build the "Add" navigation item separately
// //   BottomNavigationBarItem _buildAddNavItem() {
// //     return BottomNavigationBarItem(
// //       icon: _selectedIndex == 2
// //           ? _selectedNavIcon("assets/Icon1.png", "Add")
// //           : _unselectedNavIcon("assets/Icon1.png"),
// //       label: "Add",
// //     );
// //   }

// //   // Build the "Groups" navigation item separately
// //   BottomNavigationBarItem _buildGroupsNavItem() {
// //     return BottomNavigationBarItem(
// //       icon: _selectedIndex == 3
// //           ? _selectedNavIcon("assets/icon4.png", "Groups")
// //           : _unselectedNavIcon("assets/icon4.png"),
// //       label: " ",
// //     );
// //   }

// //   // Build the "Messages" navigation item separately
// //   BottomNavigationBarItem _buildMessagesNavItem() {
// //     return BottomNavigationBarItem(
// //       icon: _selectedIndex == 4
// //           ? _selectedNavIcon("assets/Dialog.png", "Messages")
// //           : _unselectedNavIcon("assets/Dialog.png"),
// //       label: " ",
// //     );
// //   }

// //   // Widget for selected icon with label and blue background
// //   Widget _selectedNavIcon(String imagePath, String label) {
// //     return Container(
// //       margin: EdgeInsets.symmetric(horizontal: 6),
// //       padding: EdgeInsets.all(9),
// //       decoration: BoxDecoration(
// //         color: AppColors.appButtonColors,
// //         borderRadius: BorderRadius.circular(20),
// //       ),
// //       child: Row(
// //         children: [
// //           Image.asset(
// //             imagePath,
// //             color: Colors.white,
// //             width: 22,
// //             height: 22,
// //           ),
// //           SizedBox(width: 2),
// //           Text(
// //             label,
// //             style: TextStyle(color: Colors.white, fontSize: 12),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // Widget for unselected icon (no background, just icon)
// //   Widget _unselectedNavIcon(String imagePath) {
// //     return Image.asset(
// //       imagePath,
// //       color: Colors.white,
// //       width: 24,
// //       height: 24,
// //     );
// //   }
// // }
