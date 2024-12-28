//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_drop_down.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_cubit.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_state.dart';
import 'package:inovact/features/on_boarding/presentation/screens/interest_selection.dart';

class MoreAboutYouScreen extends HookWidget {
  const MoreAboutYouScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    final instituteController = useTextEditingController();
    final locationController = useTextEditingController();
    final workController = useTextEditingController();
    final selectedDegree = useState<String?>(null);
    final graduationYear = useTextEditingController();
    final selectedRole = useState<String?>(null);

    return BlocBuilder<UserProfileCubit, UserProfileState>(
        builder: (context, state) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("Tell us more about you"),
          centerTitle: true,
          leading: IconButton(
            icon: SvgIconWidget(
              assetName: 'assets/back_icon.svg',
              size: 25,
            ),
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
              //const Text('Select your degree'),
              CustomDropdown(
                label: "Select your degree",
                hint: 'Select your degree',
                selectedValue: selectedDegree.value,
                items: [
                  "B.Sc in Computer Science",
                  "B.A in Business Management",
                  // Add more degrees here
                ],
                onChanged: (value) {
                  selectedDegree.value = value;
                },
              ),

              const SizedBox(height: 20),
              CustomTextField(
                label: "Year of graduation",
                controller: graduationYear,
                hintText: "Enter your graduation year",
                obscureText: false,
                showToggleIcon: false,
                maxLength: 4,
                keyboardType: TextInputType.number,
                toggleVisibility: null,
              ),
              const SizedBox(height: 20),
              if (state.role != "student") ...[
                CustomTextField(
                  label: "I work at",
                  controller: workController,
                  hintText: "Company/Startup name",
                ),
                const SizedBox(height: 20),
                CustomDropdown(
                  label: "Role",
                  hint: 'Manager, VP etc.',
                  selectedValue: selectedRole.value,
                  items: ['Founder', 'Manager', 'VP'],
                  onChanged: (String? value) {},
                ),
              ],
              const SizedBox(height: 20),
              // CustomTextField(
              //   label: "Where are you from",
              //   controller: locationController,
              //   hintText: "Enter your location",
              // ),
              const Spacer(),
              ElevatedButton(
                onPressed: () async {
                  final userProfileCubit = context.read<UserProfileCubit>();
                  if (instituteController.text.isEmpty ||
                      graduationYear.text.isEmpty 
                      ) {
                    showSnackbar(
                        state.role == "student"
                            ? "Please fill all the required fields"
                            : "Please provide your work details as well",
                        context);
                  } else {
                    if (state.role == "student") {
                      userProfileCubit.updateMoreAboutYou(
                        instituteName: instituteController.text,
                        graduationYear: graduationYear.text.toString(),
                        location: locationController.text,
                        degree: selectedDegree.value,
                      );
                    } else {
                      userProfileCubit.updateMoreAboutYou(
                        instituteName: instituteController.text,
                        graduationYear: graduationYear.text.toString(),
                        location: locationController.text,
                        degree: selectedDegree.value,
                        organization: workController.text,
                        organizationalRole: selectedRole.value,
                      );
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => InterestSelectionScreen(),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  backgroundColor: AppColors.appButtonColors,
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
    });
  }
}
