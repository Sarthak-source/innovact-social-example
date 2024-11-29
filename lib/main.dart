import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/bloc_provider_list.dart';
import 'package:inovact/features/add_post/presentation/screens/add_confimation_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_skill_screen.dart';
import 'package:inovact/features/auth/presentation/screens/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  //FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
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
 
  

  // Future<void> _handleUserProfile(BuildContext context) async {
  //   try {
  //     http.Response res = await UserServices.fetchCurrentUser();
  //     if (context.mounted) {
  //       if (res.statusCode == 200) {
  //         try {
  //           final data = jsonDecode(res.body);
  //           bool isProfileCompleted = data['profile_complete'] ?? false;
  //           if (context.mounted) {
  //             if (isProfileCompleted) {
  //               Navigator.of(context).pushAndRemoveUntil(
  //                   MaterialPageRoute(builder: (context) => BottomBar()),
  //                   (route) => false);
  //             } else {
  //               showSnackbar("Please complete your profile", context);
  //               Navigator.of(context).pushReplacement(MaterialPageRoute(
  //                   builder: (context) => ProfileTypeScreen(
  //                         uid: '',
  //                       )));
  //             }
  //           }
  //         } catch (e) {
  //           // Handle JSON parsing error
  //           showSnackbar("Error parsing data", context);
  //         }
  //       } else {
  //         showSnackbar("Server error: ${res.statusCode}", context);
  //       }
  //     }
  //   } catch (e) {
  //     // Handle network errors
  //     showSnackbar("Network error: $e", context);
  //   }
  // }

