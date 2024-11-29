import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_state.dart';
import 'package:inovact/features/on_boarding/presentation/screens/splash_screen.dart';
import 'package:inovact/features/sign_up/presentation/screens/profile_type.dart';

class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        // Navigate when the user state changes
        log(state.user.toString());
        if (state.user != null) {
          if (state.user!.emailVerified) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BottomBar()),
            );
          } else {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      ProfileTypeScreen(uid: state.user!.uid)),
            );
          }
        } else {
          // User is not authenticated, navigate to WelcomeScreen
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
          );
        }
      },
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.cyanAccent,
              strokeWidth: 2,
            ),
          );
        }

        // If user is authenticated, return HomeScreen, otherwise return WelcomeScreen
        if (state.user != null) {
          return const BottomBar();
        } else {
          return const WelcomeScreen();
        }
      },
    );
  }
}
