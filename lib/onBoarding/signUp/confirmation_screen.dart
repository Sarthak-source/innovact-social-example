import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/landingScreens/bottom_bar.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BottomBar(index: 4,)),
                ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/confirmation_image.png', height: 150),
              // SvgPicture.asset(
              //   "confirmation_screen_jelly.svg",
                
              // ),
// Add an asset image for the pink character
              SizedBox(height: 20),
              Text(
                "🎉 You're Officially In!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                "Your profile is now live and kicking!",
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
