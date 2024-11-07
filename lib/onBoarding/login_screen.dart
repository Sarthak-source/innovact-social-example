import 'package:flutter/material.dart';
import 'package:myapp/landingScreens/a_Home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
          
         
          TextField(
            decoration: InputDecoration(
              labelText: "Email address",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: "Password",
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.visibility),
            ),
          ),
          SizedBox(height: 20),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                // Forgot password functionality
              },
              child: Text(
                "Forgot Password?",
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ),
          SizedBox(height: 30),
             Container(
              margin: EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => HomePage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                 backgroundColor: Color(0xff1070FF),
                  minimumSize: Size(double.infinity, 48),
                ),
                child: Text(
                  "Log In",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              // Google sign-in functionality
            },
            icon: Icon(Icons.g_mobiledata, color: Colors.red),
            label: Text("Continue with Google"),
            style: ElevatedButton.styleFrom(
              foregroundColor: Colors.black, backgroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 15),
              side: BorderSide(color: Colors.grey),
              minimumSize: Size(double.infinity, 48),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Center(
              child: Text(
                "By logging in you agree to our Terms of Use",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
      
        ],),
    );
  }
}
