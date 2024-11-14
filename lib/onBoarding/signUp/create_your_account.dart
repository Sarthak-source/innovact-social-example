import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/onBoarding/login_screen.dart';
import 'package:myapp/onBoarding/signUp/enter_basic_details.dart';
import 'package:myapp/services/httpErrorHandler.dart';
import 'package:myapp/utils/snackbar.dart';

import '../../services/apiServices/userServices.dart';
import '../../utils/nextScreen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  _CreateAccountScreenState createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool hasText = false;
  final FocusNode _focusNode1 = FocusNode();
  
bool hasText1 = false;
  final FocusNode _focusNode2 = FocusNode();
  
  bool hasText2 = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isButtonEnabled = false;
  // ignore: unused_field
  bool _isLoading = false;


  @override
  void initState() {
    super.initState();
    _emailController.addListener(_checkFieldsFilled);
    _passwordController.addListener(_checkFieldsFilled);
    _confirmPasswordController.addListener(_checkFieldsFilled);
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
    _confirmPasswordController.addListener(() {
      setState(() {
        hasText2 = _confirmPasswordController.text.isNotEmpty;
      });
    });
  }

  void _checkFieldsFilled() {
    setState(() {
      _isButtonEnabled = _emailController.text.isNotEmpty &&
          _passwordController.text.isNotEmpty &&
          _confirmPasswordController.text.isNotEmpty;
    });
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  void _toggleConfirmPasswordVisibility() {
    setState(() {
      _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    });
  }

  bool _isEmailValid(String email) {
    // Simple regex for email validation
    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regex = RegExp(pattern);
    return regex.hasMatch(email);
  }

  bool _isPasswordValid(String password) {
    return password.length >= 6;
  }

  bool _isPasswordMatching() {
    return _passwordController.text == _confirmPasswordController.text;
  }

  void _showCustomDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Email Verification Sent"),
        content: Text("Please verify your email. After verifying, log in."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isFocused = _focusNode.hasFocus;
    bool isFocused1 = _focusNode1.hasFocus;
    bool isFocused2 = _focusNode2.hasFocus;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Create your account",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/back_icon.svg', // Replace with your SVG path
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            SizedBox(height: 20),
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Email address ",
                    style: TextStyle(color: const Color(0xff5A5961)),
                  ),
                  Container(
                    // decoration: BoxDecoration(
                    //   boxShadow: [
                    //     BoxShadow(
                    //       color: Colors.grey.withOpacity(0.5), // Shadow color
                    //       spreadRadius: 1, // Extent of the shadow
                    //       blurRadius: 8, // Blur intensity of the shadow
                    //       offset:
                    //           Offset(0, 3), // Position of the shadow: (x, y)
                    //     ),
                    //   ],
                    // ),
                    child: TextField(
                      controller: _emailController,
                      focusNode: _focusNode,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: Color(0xff1070FF), width: 1),
                        ),
                        hintText: "Enter email address",
                        hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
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
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Password ",
                    style: TextStyle(color: const Color(0xff5A5961)),
                  ),
                  TextField(
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    focusNode: _focusNode1,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                            BorderSide(color: Color(0xff1070FF), width: 1),
                      ),
                      hintText: "Enter your password",
                      hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                      filled: true,
                      fillColor: (isFocused1 || hasText1)
                            ? Color(0xffEFF8FF)
                            : Colors.white,
                        enabledBorder: hasText1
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
                  SizedBox(height: 20),
                  Text(
                    "Confirm Password ",
                    style: TextStyle(color: const Color(0xff5A5961)),
                  ),
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: !_isConfirmPasswordVisible,
                    focusNode: _focusNode2,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Color(0xff1070FF),
                          width: 1,
                        ),
                      ),
                      hintText: "Confirm your password",
                      hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                      filled: true,
                      fillColor: (isFocused2 || hasText2)
                            ? Color(0xffEFF8FF)
                            : Colors.white,
                        enabledBorder: hasText2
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
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8)),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: _toggleConfirmPasswordVisibility,
                      ),
                    ),
                  ),
                ]),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _isButtonEnabled
                  ? () async {
                      if (!_isEmailValid(_emailController.text)) {
                        showSnackbar(
                            "Please enter a valid email address", context);
                        return;
                      }
                      if (!_isPasswordValid(_passwordController.text)) {
                        showSnackbar(
                            "Password must be at least 6 characters long",
                            context);
                        return;
                      }

                      if (!_isPasswordMatching()) {
                        showSnackbar("Passwords do not match", context);
                        return;
                      }
                      User? user = await createAccountWithEmail(
                          _emailController.text, _passwordController.text);
                      if (user == null) {
                        showSnackbar(
                            "Something went wrong, Please try again!", context);
                      } else {
                        final uid = user.uid;
                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(uid)
                            .set({
                          'email': user.email,
                          'uid': uid,
                          'isProfileCompleted': false
                        });
                        _showCustomDialog();
                      }
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: Size(double.infinity, 48),
                backgroundColor:
                    _isButtonEnabled ? Color(0xff1070FF) : Color(0xff9C9C9C),
              ),
              child: Text(
                "Continue",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Container(
          color: Colors.white,
          margin: EdgeInsets.all(10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Already have an account? ",
                style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text(
                  " Log in",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<User?> createAccountWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      String? userToken = await userCredential.user?.getIdToken();
      if (kDebugMode) {
        print("User Token: $userToken");
      }
      FirebaseAuth.instance.currentUser?.sendEmailVerification();
      if(context.mounted){
        showSnackbar("Please check your email and verify it", context);
      }
      await FirebaseAuth.instance.currentUser?.reload();
      return userCredential.user;
    } catch (e) {
      if (e is FirebaseAuthException) {
        if (e.code == 'weak-password') {
          if(context.mounted) {
            showSnackbar("Password must be at least 6 characters long", context);
          }
        } else if (e.code == 'invalid-email') {
          if(context.mounted) {
            showSnackbar("Please enter a valid email address", context);
          }
        } else if (e.code == 'email-already-in-use') {
          if(context.mounted) {
            showSnackbar("Email is already registered. Please log in.", context);
          }
        } else {
          if(context.mounted) {
            showSnackbar("Signup Failed: ${e.message}", context);
          }
        }
      } else {
        if(context.mounted) {
          showSnackbar("Signup Failed: $e", context);
        }
      }
      return null;
    }
  }
}
