//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';
import 'package:inovact/features/sign_up/presentation/screens/interest_selection.dart';

class MoreAboutYouScreen extends HookWidget {
  const MoreAboutYouScreen({super.key, required this.uid});
  final String uid;

  @override
  Widget build(BuildContext context) {
    final instituteController = useTextEditingController();
    final locationController = useTextEditingController();
    final selectedDegree = useState<String?>(null);
    final graduationYear = useState<int?>(null);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Tell us more about you"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgressIndicatorWidget(currentStep: 2),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Institute name",
              controller: instituteController,
              hintText: "Enter your institute name",
            ),
            const SizedBox(height: 20),
            const Text('Select your degree'),
            DropdownButtonFormField<String>(
              value: selectedDegree.value,
              items: const [
                DropdownMenuItem(
                  value: "B.Sc in Computer Science",
                  child: Text("B.Sc in Computer Science"),
                ),
                DropdownMenuItem(
                  value: "B.A in Business Management",
                  child: Text("B.A in Business Management"),
                ),
                // Add more degrees here
              ],
              onChanged: (value) {
                selectedDegree.value = value;
              },
              decoration: const InputDecoration(
                hintText: "Select your degree",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Year of graduation",
              controller: TextEditingController(),
              hintText: "Enter your graduation year",
              obscureText: false,
              showToggleIcon: false,
              toggleVisibility: null,
              visibilityNotifier: null,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: "Where are you from",
              controller: locationController,
              hintText: "Enter your location",
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                // await FirebaseFirestore.instance
                //     .collection('users')
                //     .doc(uid)
                //     .update({
                //   'institute': instituteController.text,
                //   'location': locationController.text,
                //   'degree': selectedDegree.value,
                //   'graduationYear': graduationYear.value,
                // });
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InterestSelectionScreen(uid: uid),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                backgroundColor:  AppColors.appButtonColors,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text(
                "Save and Continue",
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
