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
  bool _isLoading = false;
  bool _isGoogleLoading = false;
  final FocusNode _focusNode = FocusNode();
  bool hasText = false;
  bool hasText1 = false;
  final FocusNode _focusNode1 = FocusNode();

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
    _focusNode1.addListener(() {
      setState(() {});
    });
    _emailController.addListener(() {
      setState(() {
        hasText = _emailController.text.isNotEmpty;
      });
    });

    _passwordController.addListener(() {
      setState(() {
        hasText1 = _passwordController.text.isNotEmpty;
      });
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
                Navigator.of(context).pop();
              },
              child: Text("OK"),
            ),
            TextButton(
              onPressed: () async {
                try {
                  await user.sendEmailVerification();
                  showSnackbar("Verification email sent!", context);
                  Navigator.of(context).pop();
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
    bool isFocused = _focusNode.hasFocus;
    bool isFocused1 = _focusNode1.hasFocus;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text(
            "Log in",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: SvgPicture.asset(
              'assets/back_icon.svg', // Replace with your SVG path
              // Set desired height
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(18),
            height: MediaQuery.of(context).size.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 50),
                    Text("Email address",
                        style: TextStyle(color: const Color(0xff5A5961))),
                    TextField(
                      controller: _emailController,
                      focusNode: _focusNode,
                      decoration: InputDecoration(
                        hintText: "Enter email address",
                        hintStyle: TextStyle(
                          color:
                              Color(0xff93919E), // Change hint text color here
                          fontSize: 16, // Optionally change the font size
                        ),
                        filled: true,
                        fillColor: (isFocused || hasText)
                            ? Color(0xffEFF8FF)
                            : Colors.white,
                        enabledBorder: hasText
                            ? OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(
                                    8), // Only border radius when text is filled
                              ) // No border when the text is filled
                            : OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Colors.grey.withOpacity(0.4),
                                ),
                              ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: Color(0xff1070FF), width: 1),
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Password",
                        style: TextStyle(color: const Color(0xff5A5961))),
                    TextField(
                      controller: _passwordController,
                      obscureText: !_isPasswordVisible,
                      focusNode: _focusNode1,
                      decoration: InputDecoration(
                        hintText: "Enter your password",
                        hintStyle: TextStyle(
                          color:
                              Color(0xff93919E), // Change hint text color here
                          fontSize: 16, // Optionally change the font size
                        ),
                       filled: true,
                      fillColor: (isFocused1 || hasText1)
                            ? Color(0xffEFF8FF)
                            : Colors.white,
                        enabledBorder: hasText
                            ? OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.transparent,
                                ),
                                borderRadius: BorderRadius.circular(
                                    8), // Only border radius when text is filled
                              ) // No border when the text is filled
                            : OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Colors.grey.withOpacity(0.4),
                                ),
                              ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          BorderSide(color: Color(0xff1070FF), width: 1),
                    ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8)),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: _togglePasswordVisibility,
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    Container(
                      child: ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            _isLoading = true; // Start loading
                          });

                          try {
                            UserCredential? credential = await loginWithEmail(
                              _emailController.text,
                              _passwordController.text,
                            );

                            User? user = credential?.user;
                            if (user == null) {
                              if (context.mounted) {
                                showSnackbar(
                                  "No user found with this email address. Please check the email.",
                                  context,
                                );
                              }
                              setState(() {
                                _isLoading = false; // Stop loading
                              });
                              return;
                            }
                            if (!user.emailVerified) {
                              if (context.mounted) {
                                showSnackbar(
                                    "Please verify your email before logging in.",
                                    context);
                              }
                              setState(() {
                                _isLoading = false; // Stop loading
                              });
                              return;
                            }
                            if (context.mounted) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => false
                                      ? BottomBar(index: 0)
                                      : ProfileTypeScreen(uid: user.uid),
                                ),
                              );
                            }
                          } catch (e) {
                            if (e is FirebaseAuthException) {
                              if (e.code == 'user-not-found') {
                                if (context.mounted) {
                                  showSnackbar(
                                      "No user found with this email address.",
                                      context);
                                }
                              } else if (e.code == 'wrong-password') {
                                if (context.mounted) {
                                  showSnackbar(
                                      "Incorrect password. Please try again.",
                                      context);
                                }
                              } else {
                                if (context.mounted) {
                                  showSnackbar(
                                      "An unexpected error occurred. Please try again later.",
                                      context);
                                }
                              }
                            } else {
                              if (context.mounted) {
                                showSnackbar(
                                    "An error occurred during login. Please try again later.",
                                    context);
                              }
                            }
                          } finally {
                            setState(() {
                              _isLoading = false; // Stop loading
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          backgroundColor: Color(0xff1070FF),
                          minimumSize: Size(double.infinity, 48),
                        ),
                        child: _isLoading
                            ? CircularProgressIndicator(
                                color: Colors.blue,
                              ) // Show loading indicator
                            : Text("Log In",
                                style: TextStyle(color: Colors.white)),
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
                              style: TextStyle(
                                  color: const Color.fromARGB(255, 0, 0, 0),
                                  fontSize: 14)),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      child: ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            _isGoogleLoading = true; // Start loading
                          });

                          // Google sign-in functionality
                          User? user = await loginWithGoogle();
                          setState(() {
                            _isGoogleLoading = false; // Stop loading
                          });

                          if (user != null) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => BottomBar(
                                  index: 0,
                                ),
                              ),
                            );
                          } else {
                            // Handle failed cases
                            if (context.mounted) {
                              showSnackbar(
                                  "Google sign-in failed. Please try again.",
                                  context);
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          backgroundColor: Color.fromARGB(255, 255, 255, 255),
                          minimumSize: Size(double.infinity, 48),
                        ),
                        child: _isGoogleLoading
                            ? CircularProgressIndicator(
                                color: Colors.blue,
                                strokeWidth: 2,
                              ) // Show loading indicator
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    "assets/google_logo.svg",
                                  ),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    "Continue with Google",
                                    style: TextStyle(
                                      color: const Color.fromARGB(255, 0, 0, 0),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Center(
                        child: Text("By logging in you agree to our ",
                            style: TextStyle(color: Colors.grey)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Center(
                        child: Text("Terms of Use",
                            style: TextStyle(color: Color(0xff2F2E2E))),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                )
              ],
            ),
          ),
        ));
  }

  Future<UserCredential?> loginWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      return userCredential;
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
      showSnackbar("Google sign-in failed", context);
      return null;
    }
  }

  Future<void> _sendPasswordResetEmail() async {
    try {
      await FirebaseAuth.instance
          .sendPasswordResetEmail(email: _emailController.text);
      showSnackbar("Password reset email sent!", context);
    } catch (e) {
      showSnackbar("An error occurred. Please try again.", context);
    }
  }
}
