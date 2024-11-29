import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/auth/presentation/controller/auth_event.dart';
import 'package:inovact/features/auth/presentation/controller/auth_state.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Log in"),
        centerTitle: true,
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomTextField(
                  label: "Email address",
                  controller: context.read<AuthBloc>().emailController,
                  hintText: "Enter email address",
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: "Password",
                  controller: context.read<AuthBloc>().passwordController,
                  hintText: "Enter your password",

                  obscureText: !state.isPasswordVisible, // Use the state here
                  showToggleIcon: true,
                  toggleVisibility: () {
                    context
                        .read<AuthBloc>()
                        .add(TogglePasswordVisibility()); // Dispatch event
                  },
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    context.read<AuthBloc>().add(LoginWithEmail(
                        context.read<AuthBloc>().emailController.text,
                        context.read<AuthBloc>().passwordController.text,
                        context));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.appButtonColors,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: state.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Log In",
                          style: TextStyle(color: Colors.white)),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(SendPasswordResetEmail(
                        context.read<AuthBloc>().emailController.text));
                  },
                  child: const Text("Forgot Password?"),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    context.read<AuthBloc>().add(LoginWithGoogle(context));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: state.isGoogleLoading
                      ? CircularProgressIndicator(
                          color: AppColors.appButtonColors)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset("assets/google_logo.svg",
                                height: 24),
                            const SizedBox(width: 8),
                            const Text("Continue with Google",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.w500)),
                          ],
                        ),
                ),
                // if (state.errorMessage != null)
                //   Text(state.errorMessage!,
                //       style: const TextStyle(color: Colors.red)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        //alignment: Alignment.center,
        padding: const EdgeInsets.only(right: 12, left: 12, bottom: 24),
        child: const Text(
          'By logging in you agree to our Terms of Use',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14),
        ),
      ),
    );
  }
}
