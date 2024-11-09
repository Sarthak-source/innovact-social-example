import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:myapp/landingScreens/bottom_bar.dart';
import 'package:myapp/onBoarding/signUp/profile_type.dart';
import 'package:myapp/onBoarding/splash_screen.dart';
import 'package:myapp/utils/custom_dialog.dart';
import 'package:myapp/utils/snackbar.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GoogleSignIn googleSignIn = GoogleSignIn(
    clientId:
        "696224122993-v7mho71rrgv5s98k2vo1cf09i7ggcv94.apps.googleusercontent.com",
  );

  bool _isPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  void showEmailNotVerifiedDialog(BuildContext context, User user) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Email Not Verified"),
          content: Text(
              "Please verify your email. You can resend the verification email or continue without verification."),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("OK"),
            ),
            TextButton(
              onPressed: () async {
                try {
                  // Resend the verification email
                  await user.sendEmailVerification();
                  showSnackbar("Verification email sent!", context);
                  Navigator.of(context).pop(); // Close the dialog
                } catch (e) {
                  showSnackbar(
                      "Failed to resend email verification. Please try again.",
                      context);
                }
              },
              child: Text("Resend Verification"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Log in"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(12),
        
        children: [
          SizedBox(height: 50),
          Text("Email address", style: TextStyle(color: Colors.black)),
          TextField(
            controller: _emailController,
            decoration: InputDecoration(
              hintText: "Email address",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          Text("Password", style: TextStyle(color: Colors.black)),
          TextField(
            controller: _passwordController,
            obscureText: !_isPasswordVisible,
            decoration: InputDecoration(
              hintText: "Password",
              border: OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: _togglePasswordVisibility,
              ),
            ),
          ),
          SizedBox(height: 30),
          Container(
            margin: EdgeInsets.all(10),
            child: ElevatedButton(
              onPressed: () async {
                User? user = await loginWithEmail(
                    _emailController.text, _passwordController.text);
                if (user != null) {
                  if (user.emailVerified) {
                    DocumentSnapshot userSnapshot = await FirebaseFirestore
                        .instance
                        .collection("users")
                        .doc(user.uid)
                        .get();
                    bool isProfileCompleted = userSnapshot.data() != null
                        ? userSnapshot.get('isProfileCompleted') ?? false
                        : false;
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) => isProfileCompleted
                          ? BottomBar(index: 0)
                          : ProfileTypeScreen(uid: user.uid),
                    ));
                  } else {
                    showEmailNotVerifiedDialog(context, user);
                  }
                } else {
                  showCustomDialog(context, "Invalid credentials",
                      "Please check your email or password and try again");
                  Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => WelcomeScreen()));
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: Color(0xff1070FF),
                minimumSize: Size(double.infinity, 48),
              ),
              child: Text("Log In", style: TextStyle(color: Colors.white)),
            ),
          ),
          SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                _sendPasswordResetEmail();
              },
              child: Center(
                child: Text("Forgot Password?",
                    style: TextStyle(color: Colors.blue)),
              ),
            ),
          ),
          SizedBox(height: 20),
          Container(
            margin: EdgeInsets.all(10),
            child: ElevatedButton(
              onPressed: () async {
                // Google sign-in functionality
                User? user = await loginWithGoogle();
                if (user != null) {
                  Navigator.of(context).pushReplacement(MaterialPageRoute(
                    builder: (context) => BottomBar(),
                  ));
                } else {
                  //need to handle failed cases
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: Color.fromARGB(255, 255, 255, 255),
                minimumSize: Size(double.infinity, 48),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "google_logo.svg",
                  ),
                  SizedBox(
                    width: 4,
                  ),
                  Text(
                    "Continue with Google",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Center(
              child: Text("By logging in you agree to our Terms of Use",
                  style: TextStyle(color: Colors.grey)),
            ),
          ),
        ],
      ),
    );
  }

  Future<User?> loginWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      String errorMessage;

      switch (e.code) {
        case 'invalid-email':
          errorMessage =
              "Invalid email format. Please enter a valid email address.";
          break;
        case 'user-not-found':
          errorMessage = "No user found with this email. Please sign up first.";
          break;
        case 'wrong-password':
          errorMessage = "Incorrect password. Please try again.";
          break;
        default:
          errorMessage = "Login failed. ${e.message}";
      }

      showSnackbar(errorMessage, context);
      return null;
    } catch (e) {
      showSnackbar("An unexpected error occurred. Please try again.", context);
      return null;
    }
  }

  Future<User?> loginWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);
      User? user = userCredential.user;
      if (user == null) {
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => WelcomeScreen()));
      }
      if (user != null && user.emailVerified) {
        DocumentSnapshot userSnapshot = await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .get();
        bool isProfileCompleted = userSnapshot.data() != null
            ? userSnapshot.get('isProfileCompleted') ?? false
            : false;
        if (!isProfileCompleted) {
          await FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .set({
            'email': user.email,
            'uid': user.uid,
            'isProfileCompleted': false
          });
        }
        Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (context) => isProfileCompleted
              ? BottomBar(index: 0)
              : ProfileTypeScreen(uid: user.uid),
        ));
      } else {
        print("Please verify your email");
        showSnackbar("Please verify your email", context);
      }
      return user;
    } catch (e) {
      print("Google sign-in failed: $e");
      showSnackbar("Google sign-in failed: ", context);
      return null;
    }
  }

  Future<void> _sendPasswordResetEmail() async {
    if (_emailController.text.isEmpty) {
      showSnackbar("Please enter your email address.", context);
      return;
    }

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _emailController.text,
      );
      showSnackbar(
        "Password reset email sent! Please check your inbox.",
        context,
      );
    } on FirebaseAuthException catch (e) {
      String errorMessage;

      switch (e.code) {
        case 'invalid-email':
          errorMessage = "Invalid email address.";
          break;
        case 'user-not-found':
          errorMessage = "No user found with this email.";
          break;
        default:
          errorMessage = "Failed to send reset email. ${e.message}";
      }

      showSnackbar(errorMessage, context);
    } catch (e) {
      showSnackbar("An unexpected error occurred. Please try again.", context);
    }
  }
}
