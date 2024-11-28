//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';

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

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_checkFieldsFilled);
    _passwordController.addListener(_checkFieldsFilled);
    _confirmPasswordController.addListener(_checkFieldsFilled);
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
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(children: [
        Padding(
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
                    TextField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: AppColors.appButtonColors, width: 2),
                        ),
                        hintText: "Enter email address",
                        hintStyle: TextStyle(
                          color:
                              Color(0xff93919E), // Change hint text color here
                          fontSize: 16, // Optionally change the font size
                        ),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8)),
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
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: AppColors.appButtonColors, width: 2),
                        ),
                        hintText: "Enter your password",
                        hintStyle: TextStyle(
                          color:
                              Color(0xff93919E), // Change hint text color here
                          fontSize: 16, // Optionally change the font size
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
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              BorderSide(color: AppColors.appButtonColors, width: 2),
                        ),
                        hintText: "Confirm your password",
                        hintStyle: TextStyle(
                          color:
                              Color(0xff93919E), // Change hint text color here
                          fontSize: 16, // Optionally change the font size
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
                              "Something went wrong, Please try again!",
                              context);
                        } else {
                          //final uid = user.uid;
                          // await FirebaseFirestore.instance
                          //     .collection('users')
                          //     .doc(uid)
                          //     .set({
                          //   'email': user.email,
                          //   'uid': uid,
                          //   'isProfileCompleted': false
                          // });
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
                      _isButtonEnabled ? AppColors.appButtonColors : Color(0xff9C9C9C),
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
      ]),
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
      FirebaseAuth.instance.currentUser?.sendEmailVerification();
      await FirebaseAuth.instance.currentUser?.reload();
      return userCredential.user;
    } catch (e) {
      if (e is FirebaseAuthException) {
        if (e.code == 'weak-password') {
          showSnackbar("Password must be at least 6 characters long", context);
        } else if (e.code == 'invalid-email') {
          showSnackbar("Please enter a valid email address", context);
        } else if (e.code == 'email-already-in-use') {
          showSnackbar("Email is already registered. Please log in.", context);
        } else {
          showSnackbar("Signup Failed: ${e.message}", context);
        }
      } else {
        showSnackbar("Signup Failed: $e", context);
      }
      return null;
    }
  }
}
