
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/core/utils/snackbar.dart';
import 'package:myapp/features/on_boarding/presentation/login_screen.dart';
import 'package:myapp/features/profile/presentation/feedback_page.dart';
import 'package:myapp/features/profile/presentation/user_view/user_view_about.dart';


class UserViewProfile extends StatefulWidget {
  const UserViewProfile({super.key});

  @override
  State<UserViewProfile> createState() => _UserViewProfileState();
}

class _UserViewProfileState extends State<UserViewProfile> {
  @override
  Widget build(BuildContext context) {
      return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              // Navigate back to the previous page
              Navigator.pop(context);
            },
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text('Profile', style: TextStyle(color: Colors.black)),
          actions: [
            Container(
              height: 32,
            margin: const EdgeInsets.fromLTRB(0, 0, 10, 5),
            decoration: BoxDecoration(
           
              color: const Color(0xffFFE65B),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: SvgPicture.asset(
                        "assets/profile_coin.svg",
                      ),
                  onPressed: () {}, // Placeholder for notification action
                ),
                Container(
                  padding: EdgeInsets.all(3),
                  child: Text('coins')),
              ],
            ),
          ),
            Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1),
              borderRadius: BorderRadius.circular(22),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.share,
                color: Colors.black, // Notification icon color
              ),
              onPressed: () {}, // Placeholder for notification action
            ),
          ),
           Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1),
              borderRadius: BorderRadius.circular(22),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.settings,
                color: Colors.black, //setings icon color
              ),
              onPressed: () => _showPopupMenu(context),
               // Placeholder for notisettingsfication action
            ),
          ),
          ],
        ),
        body: Column(
          children: [
          
            Container(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Center(
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: 
                             AssetImage("assets/smiley.png")
                                   ,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.blue,
                                  child: Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 15,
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
                  const SizedBox(height: 10),
                  const Text(
                    'Rahul Kumar',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Entrepreneur',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '152 connections | 04 teams',
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            // Increase coins by 500 when clicked
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 255, 255, 255),
                          
                          shape: RoundedRectangleBorder(
                             side: BorderSide(
        color: Color(0xff1070FF), // Border color
        width: 1, // Border width
      ),
                            borderRadius: BorderRadius.circular(8),
                            
                          ),
                        ),
                        child: const Text('Message',style: TextStyle(color: Color(0xff1070FF)),),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            // Increase coins by 500 when clicked
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff1070FF),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Connect',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            TabBar(
              isScrollable: false,
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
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
                  UserViewAbout(),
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


class LogoutPage extends StatefulWidget {
  @override
  _LogoutPageState createState() => _LogoutPageState();
}

class _LogoutPageState extends State<LogoutPage> {
  bool _isLoading = false;

  Future<void> _logout() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await FirebaseAuth.instance.signOut();
      // Redirect to Login page after successful logout
      showSnackbar("Logged out successfully", context);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()), // Your LoginPage path
      );
    } catch (e) {
      // Handle any errors here (optional)
      setState(() {
        _isLoading = false;
      });
      showSnackbar("Error while logged out", context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Logout")),
      body: Center(
        child: _isLoading
            ? CircularProgressIndicator()
            : ElevatedButton(
          onPressed: _logout,
          child: Text('Logout'),
        ),
      ),
    );
  }
}
