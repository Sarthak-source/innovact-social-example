import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/on_boarding/presentation/screens/splash_screen.dart';

class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: context.read<AuthBloc>().authStateChangesStream(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.cyanAccent,
              strokeWidth: 2,
            ),
          );
        }

        if (snapshot.hasError) {
          return const Center(child: Text('Something went wrong'));
        }

        final user = snapshot.data;
        log(user.toString());

        if (user != null) {
          // If user is authenticated, navigate to BottomBar
          return const BottomBar();
        } else {
          // If user is not authenticated, navigate to WelcomeScreen
          return const WelcomeScreen();
        }
      },
    );
  }
}
