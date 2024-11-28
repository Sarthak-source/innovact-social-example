import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:inovact/core/common_widgets/custom_bottom_nav_bar.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/utils/snackbar.dart';

class LoginScreen extends HookWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isPasswordVisible = useState(false);
    final isLoading = useState(false);
    final isGoogleLoading = useState(false);
    final googleSignIn = GoogleSignIn(
      clientId:
          "696224122993-v7mho71rrgv5s98k2vo1cf09i7ggcv94.apps.googleusercontent.com",
    );

    void togglePasswordVisibility() {
      isPasswordVisible.value = !isPasswordVisible.value;
    }

    Future<void> sendPasswordResetEmail() async {
      try {
        await FirebaseAuth.instance
            .sendPasswordResetEmail(email: emailController.text);
        showSnackbar("Password reset email sent!", context);
      } catch (e) {
        showSnackbar("An error occurred. Please try again.", context);
      }
    }

    Future<UserCredential?> loginWithEmail(
        String email, String password) async {
      try {
        return await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: email, password: password);
      } catch (e) {
        showSnackbar("Login failed. ${e.toString()}", context);
        return null;
      }
    }

    Future<User?> loginWithGoogle() async {
      try {
        final googleUser = await googleSignIn.signIn();
        if (googleUser == null) return null;

        final googleAuth = await googleUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        final userCredential =
            await FirebaseAuth.instance.signInWithCredential(credential);
        return userCredential.user;
      } catch (e) {
        showSnackbar("Google sign-in failed. ${e.toString()}", context);
        return null;
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Log in",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            CustomTextField(
              label: "Email address",
              controller: emailController,
              hintText: "Enter email address",
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Password",
              controller: passwordController,
              hintText: "Enter your password",
              obscureText: true,
              showToggleIcon: true,
              visibilityNotifier: isPasswordVisible,
              toggleVisibility: togglePasswordVisibility,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                isLoading.value = true;
                try {
                  final userCredential = await loginWithEmail(
                      emailController.text, passwordController.text);

                  if (userCredential?.user != null) {
                    // Navigate based on user state
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const BottomBar()),
                    );
                  }
                } finally {
                  isLoading.value = false;
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.appButtonColors,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: isLoading.value
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text("Log In", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: sendPasswordResetEmail,
              child: const Text("Forgot Password?"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                isGoogleLoading.value = true;
                try {
                  final user = await loginWithGoogle();
                  if (user != null) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const BottomBar()),
                    );
                  }
                } finally {
                  isGoogleLoading.value = false;
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: isGoogleLoading.value
                  ? const CircularProgressIndicator(color: Colors.blue)
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset("assets/google_logo.svg", height: 24),
                        const SizedBox(width: 8),
                        const Text("Continue with Google",
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w500)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
