import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
//import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:myapp/landingScreens/bottom_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:myapp/onBoarding/signUp/enter_basic_details.dart';
import 'package:myapp/onBoarding/signUp/mentor_signup_details.dart';
import 'package:myapp/onBoarding/signUp/more_about_you.dart';
import 'package:myapp/onBoarding/signUp/profile_type.dart';
import 'package:myapp/onBoarding/splash_screen.dart';
import 'package:myapp/services/apiServices/userServices.dart';
import 'package:myapp/services/httpErrorHandler.dart';
import 'package:myapp/utils/snackbar.dart';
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
      // options: DefaultFirebaseOptions.currentPlatform,
      );
  // runApp(
  //   DevicePreview(
  //     enabled: true,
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
                  color: Colors.cyanAccent, strokeWidth: 2));
        } else if (snapshot.hasData) {
          _handleUserProfile(context);
          return BottomBar(
            index: 0,
          );
        } else {
          return WelcomeScreen();
        }
      },
    );
  }

  Future<void> _handleUserProfile(BuildContext context) async {
    http.Response res = await UserServices.fetchCurrentUser();
    if (context.mounted) {
      httpErrorHandle(
        res: res,
        context: context,
        onSuccess: () {
          final data = jsonDecode(res.body);
          bool isProfileCompleted = data['profile_complete'] ?? false;
          if (context.mounted) {
            if (isProfileCompleted) {
              Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => BottomBar(index: 0)),
                  (route) => false);
            } else {
              showSnackbar("Please complete your profile", context);
              Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => ProfileTypeScreen()));
            }
          }
        },
      );
    }
  }
}
