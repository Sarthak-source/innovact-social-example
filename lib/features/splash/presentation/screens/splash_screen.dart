import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
import 'package:inovact/features/sign_up/presentation/screens/create_your_account.dart';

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
      body: Container(
        margin: EdgeInsets.all(5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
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
            SizedBox(height: 20,),
            Expanded(
              flex: 3,
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                      8.0), // Rounded corners for the image
                  child: Image.asset('assets/splash_image.png'),
                  // Project image
                ),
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
                  backgroundColor: AppColors.appButtonColors,
                  minimumSize: Size(double.infinity, 48),
                ),
                child: Text(
                  "Sign Up",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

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
                      // MaterialPageRoute(builder: (context) => LoginScreen()),
                      MaterialPageRoute(builder: (context) => LoginView()),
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
            SizedBox(height: 20),
            // Spacer(),
          ],
        ),
      ),
    );
  }
}
