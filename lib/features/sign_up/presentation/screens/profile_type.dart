//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';
import 'package:inovact/features/sign_up/presentation/screens/enter_basic_details.dart';

class ProfileTypeScreen extends HookWidget {
  const ProfileTypeScreen({super.key, required this.uid});
  final String uid;

  @override
  Widget build(BuildContext context) {
    final selectedIndex = useState<int>(-1);

    final List<Map<String, dynamic>> profileOptions = [
      {"svgPath": "assets/smiley3.png", "text": "I'm a student"},
      {"svgPath": 'assets/smiley1.png', "text": "I'm an entrepreneur"},
      {"svgPath": 'assets/smiley2.png', "text": "I can be a mentor"},
    ];

    void selectProfileType(int index) {
      selectedIndex.value = index;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Select your profile type"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const ProgressIndicatorWidget(currentStep: 0),
            const SizedBox(height: 40),
            Expanded(
              child: ListView.builder(
                itemCount: profileOptions.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedIndex.value == index;
                  return GestureDetector(
                    onTap: () => selectProfileType(index),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16.0),
                      decoration: BoxDecoration(
                        color:
                            isSelected ?  AppColors.appButtonColors : Colors.white,
                        borderRadius: BorderRadius.circular(12.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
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
                  );
                },
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: selectedIndex.value == -1
                  ? null
                  : () async {
                      // await FirebaseFirestore.instance
                      //     .collection('users')
                      //     .doc(uid)
                      //     .update({
                      //   'profileType': profileOptions[selectedIndex.value]
                      //       ['text'],
                      // });
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BasicDetailsScreen(uid: uid),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor:  AppColors.appButtonColors,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text(
                "Continue",
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
