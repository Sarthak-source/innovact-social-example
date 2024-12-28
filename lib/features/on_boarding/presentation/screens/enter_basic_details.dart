import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_cubit.dart';
import 'package:inovact/features/on_boarding/presentation/screens/more_about_you.dart';

class BasicDetailsScreen extends HookWidget {
  const BasicDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Using hooks for text controllers
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final bioController = useTextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Enter basic details"),
        centerTitle: true,
        leading: IconButton(
          icon: const SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 25,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const ProgressIndicatorWidget(currentStep: 1),
            const SizedBox(height: 20),

            // First Name TextField
            CustomTextField(
              controller: firstNameController,
              label: 'First Name',
              hintText: 'Enter your First name',
            ),
            const SizedBox(height: 20),

            // Last Name TextField
            CustomTextField(
              controller: lastNameController,
              label: "Last Name",
              hintText: "Enter your last name",
            ),
            const SizedBox(height: 20),

            // Bio TextField
            Stack(
              children: [
                CustomTextField(
                  controller: bioController,
                  maxLength: 200,
                  maxLines: 5,
                  minLength: 20,
                  label: "Bio",
                  hintText: "Tell people about yourself",
                ),
              ],
            ),
            const Spacer(),

            // Continue Button
            Container(
              margin: const EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () {
                  final firstName = firstNameController.text.trim();
                  final lastName = lastNameController.text.trim();
                  final bio = bioController.text.trim();

                  if (firstName.isEmpty) {
                    showSnackbar('First name is required.', context);
                  } else if (lastName.isEmpty) {
                    showSnackbar('Last name is required.', context);
                  } else if (bio.isEmpty) {
                    showSnackbar('Bio is required.', context);
                  } else if (bio.length < 5 || bio.length > 200) {
                    showSnackbar(
                        'Bio must be between 5 and 200 characters.', context);
                  } else {
                    // Call cubit to update details
                    final userProfileCubit = context.read<UserProfileCubit>();
                    userProfileCubit.updateBasicDetails(
                      firstName: firstName,
                      lastName: lastName,
                      bio: bio,
                    );

                    // Navigate to the next screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MoreAboutYouScreen(),
                      ),
                    );
                  }

                  // Access the cubit and update state
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  backgroundColor: AppColors.appButtonColors,
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
