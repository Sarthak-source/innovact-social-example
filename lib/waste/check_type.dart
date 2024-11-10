import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/onBoarding/signUp/enter_basic_details.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';

class InterestCheckScreen extends StatefulWidget {
  const InterestCheckScreen({super.key});

  @override
  _InterestCheckScreenState createState() => _InterestCheckScreenState();
}

class _InterestCheckScreenState extends State<InterestCheckScreen> {
  int selectedIndex = -1;
  final List<Map<String, dynamic>> profileOptions = [
    {"svgPath": 'google_logo.svg',"smiley": "😂", "text": "I'm a student"},
    {"svgPath": 'smiley1.svg', "smiley": "😂","text": "I'm an entrepreneur"},
    {"svgPath": 'assets/svg/mentor_icon.svg', "smiley": "😂","text": "I can be a mentor"},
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Select your profile type"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ProgressIndicatorWidget(currentStep: 2),
            SizedBox(height: 40),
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
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16.0),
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
                        leading: SvgPicture.asset(
                          profileOptions[index]["svgPath"],
                          color: isSelected ? Colors.white : Colors.black,
                          height: 40.0,
                          width: 40.0,
                        ),
                        title: Row(
                          children: [
                              Text(
                              profileOptions[index]["smiley"],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              profileOptions[index]["text"],
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Continue button
            Spacer(),
            Container(
              child: ElevatedButton(
                onPressed: () async {
                  // Add your desired action here for when the button is pressed.
                  // For example, you could navigate to a new screen.
                 
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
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
  final String svgPath;
  final String label;
  final String smiley;
  final bool isSelected;
  final VoidCallback onTap;

  const ProfileOption({
    super.key,
    required this.svgPath,
    required this.smiley,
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
              SvgPicture.asset(
                svgPath,
                height: 24.0,
                width: 24.0,
                color: isSelected ? Colors.blue : Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(smiley),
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
