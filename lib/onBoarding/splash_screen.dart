import 'package:flutter/material.dart';
import 'package:myapp/onBoarding/login_screen.dart';
import 'package:myapp/onBoarding/signUp/create_your_account.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(children: [
        Container(
          margin: EdgeInsets.all(5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Row(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  
              Text(
                    "Inovact",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    " Social",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 39, 103, 241),
                    ),
                  ),
                ],
              ),
             SizedBox(height: 40),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                      8.0), // Rounded corners for the image
                  child:
                      Image.asset('assets/splash_image.png'), // Project image
                ),
              ),
              //     //   Positioned(
              //     //     top: 20,
              //     //     left: 30,
              //     //     child: Text(
              //     //       "Sup! Wanna collab\nfor my startup?",
              //     //       style: TextStyle(
              //     //         color: Colors.blueAccent,
              //     //         fontWeight: FontWeight.bold,
              //     //       ),
              //     //     ),
              //     //   ),
              //     //   Positioned(
              //     //     top: 20,
              //     //     right: 20,
              //     //     child: Text(
              //     //       "New ideas everyday 🚀",
              //     //       style: TextStyle(
              //     //         color: Colors.purple,
              //     //         fontWeight: FontWeight.bold,
              //     //       ),
              //     //     ),
              //     //   ),
              //   ],
              // ),
              SizedBox(height: 20),
              Text(
                "New-age social networking platform",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              Container(
                margin: EdgeInsets.all(12),
                child: Text(
                  "Connect, collaborate, and make things happen with like-minded innovators",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              ),
              // Spacer(),
              // TextButton(
              //   onPressed: () {
              //     // Handle Join Team action
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //           builder: (context) => CreateAccountScreen()),
              //     );
              //   },
              //   style: TextButton.styleFrom(
              //     foregroundColor: Colors.white,
              //     backgroundColor: const Color.fromRGBO(
              //         16, 112, 255, 1), // Button background color
              //   ),
              //   child: Center(
              //     child: Container(
              //       margin: EdgeInsets.all(10),
              //       width: 90, // Fixed width for button
              //       padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
              //       child: Center(
              //         child: Row(
              //           children: [
              //             // Join team icon
              //             const SizedBox(width: 8),
              //             const Text('Sign Up'), // Join team button text
              //           ],
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              SizedBox(height: 100),
              Container(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => CreateAccountScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    backgroundColor: Color(0xff1070FF),
                    minimumSize: Size(double.infinity, 48),
                  ),
                  child: Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              // ElevatedButton(
              //   onPressed: () {
              //     // Navigate to sign up screen
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //           builder: (context) => CreateAccountScreen()),
              //     );
              //   },
              //   style: ElevatedButton.styleFrom(

              //     maximumSize: Size(150, 40),//w,h
              //     backgroundColor: Colors.blue,
              //     padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
              //   ),
              //   child: Text("Sign up",selectionColor: Colors.white,),
              // ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 0, 0, 0),
                      //    fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Navigate to login screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Log in",
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xff3E8BFF),
                        //fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              // Spacer(),
            ],
          ),
        ),
      ]),
    );
  }
}
