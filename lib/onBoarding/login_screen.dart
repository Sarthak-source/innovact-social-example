import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:myapp/landingScreens/bottom_bar.dart';
import 'package:myapp/onBoarding/signUp/profile_type.dart';
import 'package:myapp/onBoarding/splash_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GoogleSignIn googleSignIn = GoogleSignIn(
    clientId: "696224122993-v7mho71rrgv5s98k2vo1cf09i7ggcv94.apps.googleusercontent.com",
  );

  bool _isPasswordVisible = false;

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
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
                User? user = await loginWithEmail(_emailController.text, _passwordController.text);
                if (user != null) {
                  if (user.emailVerified) {
                    DocumentSnapshot userSnapshot = await FirebaseFirestore.instance.collection("users").doc(user.uid).get();
                    bool isProfileCompleted = userSnapshot.data() != null ? userSnapshot.get('isProfileCompleted') ?? false : false;
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                      builder: (context) => isProfileCompleted ? BottomBar(index: 0) : ProfileTypeScreen(uid: user.uid),
                    ));
                  } else {
                    print("Please verify your email");
                  }
                } else {
                  print("Login failed, user not found");
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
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

              },
              child: Center(
                child: Text("Forgot Password?", style: TextStyle(color: Colors.blue)),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () async {
              User? user = await loginWithGoogle();
              if (user == null) {
                print("Google login failed");
              }
            },
            icon: Icon(Icons.g_mobiledata, color: Colors.red),
            label: Text("Continue with Google"),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.black,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              side: BorderSide(color: Colors.grey),
              minimumSize: Size(double.infinity, 48),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Center(
              child: Text("By logging in you agree to our Terms of Use", style: TextStyle(color: Colors.grey)),
            ),
          ),
        ],
      ),
    );
  }

  Future<User?> loginWithEmail(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    } catch (e) {
      print("Login failed: $e");
      return null;
    }
  }

  Future<User?> loginWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      UserCredential userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      User? user = userCredential.user;
      if(user==null) {
        Navigator.of(context).pushReplacement(MaterialPageRoute(
            builder: (context) => WelcomeScreen()));
      }
      if (user !=null && user.emailVerified) {
        DocumentSnapshot userSnapshot = await FirebaseFirestore.instance.collection("users").doc(user.uid).get();
        bool isProfileCompleted = userSnapshot.data() != null ? userSnapshot.get('isProfileCompleted') ?? false : false;
        if(!isProfileCompleted){
          await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
            'email': user.email,
            'uid': user.uid,
            'isProfileCompleted':false
          });
        }
        Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (context) => isProfileCompleted ? BottomBar(index: 0) : ProfileTypeScreen(uid: user.uid),
        ));
      } else {
        print("Please verify your email");
      }
      return user;
    } catch (e) {
      print("Google sign-in failed: $e");
      return null;
    }
  }

}
