import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/onBoarding/signUp/enter_basic_details.dart';
import 'package:myapp/onBoarding/signUp/entrepren_basic_details.dart';
import 'package:myapp/onBoarding/signUp/mentor_basic_details.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';
import 'package:myapp/utils/nextScreen.dart';

class ProfileTypeScreen extends StatefulWidget {
  const ProfileTypeScreen({super.key});

  @override
  _ProfileTypeScreenState createState() => _ProfileTypeScreenState();
}

class _ProfileTypeScreenState extends State<ProfileTypeScreen> {
  int selectedIndex = -1;
  final List<Map<String, dynamic>> profileOptions = [
    {"svgPath": "assets/smiley3.png", "text": "I'm a student"},
    {"svgPath": 'assets/smiley1.png', "text": "I'm an entrepreneur"},
    {"svgPath": 'assets/smiley2.png', "text": "I can be a mentor"},
  ];
  void selectProfileType(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Select your profile type",
          style: TextStyle(
              fontSize: 18, color: Colors.black, fontWeight: FontWeight.w500),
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ProgressIndicatorWidget(currentStep: 0),
            SizedBox(
              height: 40,
            ),
            // Profile options
            Expanded(
              child: ListView.builder(
                itemCount: profileOptions.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(5),
                          margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),
                          decoration: BoxDecoration(
                            color: isSelected ? Color(0xff1070FF) : Colors.white,
                            borderRadius: BorderRadius.circular(12.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ListTile(
                            leading: Image.asset(
                              profileOptions[index]["svgPath"],
                              height: 40.0,
                              width: 40.0,
                            ),
                            title: Text(
                              profileOptions[index]["text"],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Continue button
            
            Container(
              child: ElevatedButton(
                // onPressed: () async {
                //   Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => BasicDetailsScreen( )),
                //   );
                // },
                onPressed: () async {
                  if (selectedIndex == 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => BasicDetailsScreen()),
                    );
                  } else if (selectedIndex == 1) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EntreprenBasicDetails()),
                    );
                  } else if (selectedIndex == 2) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => MentorBasicDetails()),
                    );
                  } else {
                    // Handle other cases if needed
                  }
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  backgroundColor: Color(0xff1070FF),
                  minimumSize: Size(double.infinity, 48),
                ),
                child: Text(
                  "Continue",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class ProfileOption extends StatelessWidget {
  final IconData? icon;
  final String? svgPath; // Add SVG path as an optional parameter
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const ProfileOption({
    super.key,
    this.icon,
    this.svgPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ElevatedButton(
        onPressed: () {},
        child: Container(
          padding: EdgeInsets.all(16.0),
          margin: EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
            color: isSelected
                ? Color(0xff1070FF)
                : const Color.fromARGB(255, 255, 248, 248),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            children: [
              if (svgPath != null)
                SvgPicture.asset(
                  svgPath!,
                  height: 24.0,
                  width: 24.0,
                  color: isSelected ? Colors.blue : Colors.grey,
                )
              else if (icon != null)
                Icon(
                  icon,
                  color: isSelected ? Colors.blue : Colors.grey,
                ),
              const SizedBox(width: 8),
              Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
              SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? const Color.fromARGB(255, 255, 255, 255)
                      : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
