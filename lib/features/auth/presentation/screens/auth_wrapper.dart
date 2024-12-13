import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_state.dart';
import 'package:inovact/features/on_boarding/presentation/screens/profile_type.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) async {
        if (state.user != null) {
          context.read<ProfileCubit>().fetchUserProfile();
        }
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
          return BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, profileState) {
              log('ProfileCubit State: ${profileState.toString()}');

              if (profileState.isLoading) {
                return Scaffold(
                  body: const Center(
                    child: CircularProgressIndicator(color: Colors.green),
                  ),
                );
              }

              if (profileState.profileData != null) {
                log("Profile data fetched successfully.");
                final isProfileComplete = context
                    .read<ProfileCubit>()
                    .isProfileComplete(profileState.profileData!);

                log("isProfileComplete: $isProfileComplete");

                if (isProfileComplete) {
                  log('Profile is complete, navigating to BottomBar');
                  return const BottomBar();
                } else {
                  log('Profile is incomplete, navigating to ProfileTypeScreen');
                  return const ProfileTypeScreen();
                }
              } else if (profileState.errorMessage != null) {
                log('Error fetching profile: ${profileState.errorMessage}');
                return const WelcomeScreen();
              } else {
                return const Center(child: Text('No profile data available'));
              }
            },
          );
        }
      },
    );
  }
}
