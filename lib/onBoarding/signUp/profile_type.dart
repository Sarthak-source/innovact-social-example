import 'package:flutter/material.dart';
import 'package:myapp/onBoarding/signUp/enter_basic_details.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';

class ProfileTypeScreen extends StatefulWidget {
  const ProfileTypeScreen({super.key});

  @override
  _ProfileTypeScreenState createState() => _ProfileTypeScreenState();
}

class _ProfileTypeScreenState extends State<ProfileTypeScreen> {
  int selectedIndex = -1;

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
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          //  mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: ProgressIndicatorWidget(currentStep: 0)),
            SizedBox(height: 20),
            ProfileOption(
              icon: Icons.school,
              label: "I'm a student",
              isSelected: selectedIndex == 0,
              onTap: () => selectProfileType(0),
            ),
            ProfileOption(
              icon: Icons.business,
              label: "I'm an entrepreneur",
              isSelected: selectedIndex == 1,
              onTap: () => selectProfileType(1),
            ),
            ProfileOption(
              icon: Icons.person,
              label: "I can be a mentor",
              isSelected: selectedIndex == 2,
              onTap: () => selectProfileType(2),
            ),
            SizedBox(height: 30),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BasicDetailsScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                backgroundColor: Color(0xff1070FF),
                minimumSize: Size(double.infinity, 48),
              ),
              child: Text(
                "Continue",
                style: TextStyle(color: Colors.white),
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
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const ProfileOption({
    super.key,
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.0),
        margin: EdgeInsets.symmetric(vertical: 8.0),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xff1070FF): const Color.fromARGB(255, 255, 248, 248),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
            SizedBox(width: 10),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? const Color.fromARGB(255, 255, 255, 255) : Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
