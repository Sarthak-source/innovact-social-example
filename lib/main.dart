import 'dart:convert';

//import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/core/constants/app_colors.dart';
import 'package:myapp/core/services/api_services/user_services.dart';
import 'package:myapp/core/shared_cubits/bloc_provider_list.dart';
import 'package:myapp/core/utils/snackbar.dart';
import 'package:myapp/features/add_post/presentation/screens/add_confimation_screen.dart';
import 'package:myapp/features/add_post/presentation/screens/add_description_screen.dart';
import 'package:myapp/features/add_post/presentation/screens/add_key_word.dart';
import 'package:myapp/features/add_post/presentation/screens/add_post_screen.dart';
import 'package:myapp/features/add_post/presentation/screens/add_skill_screen.dart';
import 'package:myapp/features/add_post/presentation/screens/add_status_screen.dart';
import 'package:myapp/features/add_post/presentation/screens/add_team_role_screen.dart';
import 'package:myapp/features/auth/presentation/screens/profile_type.dart';

import 'core/common_widgets/custom_bottom_nav_bar.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: BlocProviderList.getProviders(context),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        //initialRoute: '/',
        routes: {
          '/title-screen': (context) => Step1TitleScreen(),
          '/description': (context) => Step2DescriptionScreen(),
          '/keywords': (context) => Step3KeywordsScreen(),
          '/status': (context) => Step4StatusScreen(),
          '/team-role': (context) => Step5TeamRoleScreen(),
          '/mentor-skills': (context) => Step6MentorSkillsScreen(),
          '/confirmation': (context) => Step7ConfirmationScreen(),
        },
        theme: ThemeData(
          fontFamily: 'Roboto',
          colorScheme:
              ColorScheme.fromSeed(seedColor: AppColors.appButtonColors),
          visualDensity: VisualDensity.adaptivePlatformDensity,
          scaffoldBackgroundColor: Colors.white,
        ),
        home: AuthenticationWrapper(),
      ),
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
          return BottomBar();
        } else {
          return BottomBar();
          //return WelcomeScreen();
        }
      },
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
