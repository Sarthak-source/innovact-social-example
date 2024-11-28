import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';


class InterestCheckScreen extends StatefulWidget {
  const InterestCheckScreen({super.key});

  @override
  _InterestCheckScreenState createState() => _InterestCheckScreenState();
}

class _InterestCheckScreenState extends State<InterestCheckScreen> {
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
            ProgressIndicatorWidget(currentStep: 0),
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
                        color: isSelected ? AppColors.appButtonColors : Colors.white,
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
                        title: Row(
                          children: [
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
                  backgroundColor: AppColors.appButtonColors,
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
                ? AppColors.appButtonColors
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
