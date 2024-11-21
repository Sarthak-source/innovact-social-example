import 'dart:convert';

//import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/core/services/api_services/user_services.dart';
import 'package:myapp/core/shared_cubits/bloc_provider_list.dart';
import 'package:myapp/core/utils/snackbar.dart';
import 'package:myapp/features/auth/presentation/screens/profile_type.dart';
import 'package:myapp/features/on_boarding/presentation/screens/splash_screen.dart';

import 'core/common_widgets/custom_bottom_nav_bar.dart';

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
    return MultiBlocProvider(
      providers: BlocProviderList.getProviders(context),
      child: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
                child: CircularProgressIndicator(
                    color: Colors.cyanAccent, strokeWidth: 2));
          } else if (snapshot.hasData) {
            _handleUserProfile(context);
            return BottomBar();
          } else {
            return WelcomeScreen();
          }
        },
      ),
    );
  }

  Future<void> _handleUserProfile(BuildContext context) async {
    try {
      http.Response res = await UserServices.fetchCurrentUser();
      if (context.mounted) {
        if (res.statusCode == 200) {
          try {
            final data = jsonDecode(res.body);
            bool isProfileCompleted = data['profile_complete'] ?? false;
            if (context.mounted) {
              if (isProfileCompleted) {
                Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => BottomBar()),
                    (route) => false);
              } else {
                showSnackbar("Please complete your profile", context);
                Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => ProfileTypeScreen(
                          uid: '',
                        )));
              }
            }
          } catch (e) {
            // Handle JSON parsing error
            showSnackbar("Error parsing data", context);
          }
        } else {
          showSnackbar("Server error: ${res.statusCode}", context);
        }
      }
    } catch (e) {
      // Handle network errors
      showSnackbar("Network error: $e", context);
    }
  }
}
