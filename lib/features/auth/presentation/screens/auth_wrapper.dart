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
      listener: (context, state) {
        log('Authentication State: ${state.user.toString()}'); // Log authentication state

        if (state.user != null) {
          log('Authenticated user: ${state.user!.email}'); // Log user email
          if (state.user!.emailVerified) {
            // User is authenticated and email verified
            // Call fetchUserProfile to get user profile data
            //context.read<ProfileCubit>().fetchUserProfile();

            // You can check profile completion here directly using ProfileCubit
            context.read<ProfileCubit>().stream.listen((profileState) {
              bool isProfileComplete =
                  profileState.profileData?['first_name']==null;

              if (isProfileComplete) {
                log('Profile is complete, navigating to BottomBar');
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const BottomBar()),
                );
              } else {
                log('Profile is not complete, navigating to ProfileTypeScreen');
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => ProfileTypeScreen()),
                );
              }
            });
          }
        } else {
          // User is not authenticated, navigate to WelcomeScreen
          log('User not authenticated');
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
          );
        }
      },
      builder: (context, state) {
        if (state.isLoading) {
          log('Loading authentication state');
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.cyanAccent,
              strokeWidth: 2,
            ),
          );
        }

        // If user is authenticated, return BottomBar, otherwise return WelcomeScreen
        if (state.user != null) {
          log('User is authenticated: ${state.user!.email}');
          return BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, profileState) {
              log('ProfileCubit State: ${profileState.profileData.toString()}'); // Log profile state

              if (profileState.isLoading) {
                log('Loading profile data...');
                return Scaffold(body: const Center(child: CircularProgressIndicator(color: Colors.green,)));
              } else if (profileState.profileData != null) {
                log('Profile Data: ${profileState.profileData}');

                // Check if profile data has "success" and navigate accordingly
                bool isProfileComplete =
                    profileState.profileData!['first_name']==null;
                if (isProfileComplete) {
                  log('Profile is complete, navigating to BottomBar');
                  return const BottomBar();
                } else {
                  log('Profile is not complete, navigating to ProfileTypeScreen');
                  return ProfileTypeScreen(); // Navigate to ProfileTypeScreen if profile is incomplete
                }
              } else if (profileState.errorMessage != null) {
                log('Profile Error: ${profileState.errorMessage}');
                return Center(
                    child: Text('Error: ${profileState.errorMessage}'));
              } else {
                log('No profile data available');
                return const Center(child: Text('No profile data available'));
              }
            },
          );
        } else {
          log('Navigating to WelcomeScreen');
          return const WelcomeScreen();
        }
      },
    );
  }
}
