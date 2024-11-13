import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:myapp/landingScreens/bottom_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myapp/onBoarding/signUp/mentor_signup_details.dart';
import 'package:myapp/onBoarding/signUp/profile_type.dart';
import 'package:myapp/onBoarding/splash_screen.dart';
import 'firebase_options.dart';
import 'onBoarding/login_screen.dart';
//import 'package:myapp/Landing_screens/home.dart';

// WidgetsFlutterBinding.ensureInitialized();
// await Firebase.initializeApp(
//   options: DefaultFirebaseOptions.currentPlatform,
// );
// runApp( MyApp());

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
   // options: DefaultFirebaseOptions.currentPlatform,//to run app in the chrome
  );
  // runApp(
  //   DevicePreview(
  //     enabled: false,
  //     tools: const [
  //       ...DevicePreview.defaultTools,
  //     ],
  //     builder: (context) => const MyApp(),
  //   ),
  // );
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthenticationWrapper(),
     
    );
  }
}

// This widget checks the auth state and navigates accordingly
class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
              child: CircularProgressIndicator(
            color: Colors.cyanAccent,
            strokeWidth: 2,
          ));
        }
        if (snapshot.hasData) {
          // return FutureBuilder<DocumentSnapshot>(
          //   future: FirebaseFirestore.instance
          //       .collection("users")
          //       .doc(snapshot.data!.uid)
          //       .get(),
          //   builder: (context, userSnapshot) {
          //     if (userSnapshot.connectionState == ConnectionState.waiting) {
          //       return Center(child: CircularProgressIndicator());
          //     }
          //     User? user = snapshot.data;
          //     if (user == null) {
          //       return WelcomeScreen();
          //     }
          //     if (user.emailVerified) {
          //       bool isProfileCompleted =
          //           userSnapshot.data?.get('isProfileCompleted') ?? false;
          //       return isProfileCompleted
          //           ? BottomBar(
          //               index: 0,
          //             )
          //           : ProfileTypeScreen(uid: snapshot.data!.uid);
          //     } else {
          //       return LoginScreen();
          //     }
          //   },
          // );
          return WelcomeScreen();
        } else {
          return WelcomeScreen();
        }
      },
    );
  }
}
