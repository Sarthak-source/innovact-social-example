import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_state.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) async {
        context.read<ProfileCubit>().initializeProfile();
      },
      builder: (context, state) {
        if (state.isLoading) {
          log('Loading authentication state');
          return Scaffold(
            body: const Center(
              child: CircularProgressIndicator(
                color: Colors.cyanAccent,
                strokeWidth: 2,
              ),
            ),
          );
        } else {
          if (state.user != null) {
            return HotspotProvider(child: BottomBar());
          } else {
            return WelcomeScreen();
          }
        }
      },
    );
  }
}
