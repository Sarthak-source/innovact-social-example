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
        // log('Authentication State: ${state.user.toString()}');

        // if (state.user != null && state.user!.emailVerified) {
        //   log('Authenticated user: ${state.user!.email}, email verified.');

        //   // Trigger fetching the user profile when the user is authenticated
        //   //await context.read<ProfileCubit>().fetchUserProfile();
        // } else if (state.user == null) {
        //   log('User not authenticated, navigating to WelcomeScreen');
        //   await Navigator.pushReplacement(
        //     context,
        //     MaterialPageRoute(builder: (context) => const WelcomeScreen()),
        //   );
        // }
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
        }

        if (state.user != null) {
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
              // else if (profileState.profileData == null) {
              //   return Text('something went wrong');
              // } 
              else if (profileState.profileData != null) {
                bool isProfileComplete =
                    profileState.profileData!['first_name'] != null ||
                        profileState.profileData!['first_name']
                            .toString()
                            .isEmpty;

                log("isProfileComplete ${isProfileComplete.toString()}");

                if (isProfileComplete) {
                  log('Profile is complete, navigating to BottomBar');
                  return const BottomBar();
                } else {
                  log('Profile is incomplete, navigating to ProfileTypeScreen');
                  return ProfileTypeScreen();
                }
              } else if (profileState.errorMessage != null) {
                return WelcomeScreen();
              } else {
                return const Center(child: Text('No profile data available'));
              }
            },
          );
        } else {
          return const WelcomeScreen();
        }
      },
    );
  }
}
