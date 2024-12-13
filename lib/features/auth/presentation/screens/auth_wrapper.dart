import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_state.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';

class AuthenticationWrapper extends StatelessWidget {
  const AuthenticationWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    //DioClient dioClient = DioClient(ApiEndpoints.baseUrl);

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) async {
        // Add logic to trigger the profile fetch when user is logged in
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
        }

        if (state.user != null) {
          return BottomBar();
        } else {
          return const WelcomeScreen();
        }
      },
    );
  }
}
