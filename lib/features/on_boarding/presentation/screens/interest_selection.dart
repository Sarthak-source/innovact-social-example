//import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/widgets/project_indicator.dart';
import 'package:inovact/features/on_boarding/presentation/controller/onboarding_cubit.dart';
import 'package:inovact/features/on_boarding/presentation/screens/confirmation_screen.dart';

class InterestSelectionScreen extends HookWidget {
  const InterestSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Choose your area of interest"),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            ProgressIndicatorWidget(currentStep: 4),
            const SizedBox(height: 20),
            const Text(
              "Select 3 or more to continue",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  context.watch<UserProfileCubit>().interests.map((interest) {
                final isSelected = context
                    .watch<UserProfileCubit>()
                    .state
                    .userInterests
                    .contains(interest);
                return ChoiceChip(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  showCheckmark: false,
                  label: Text(
                    interest['interest'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w500 : FontWeight.w300,
                      color:
                          isSelected ? AppColors.appButtonColors : Colors.black,
                    ),
                  ),
                  selected: isSelected,
                  onSelected: (_) {
                    context
                        .read<UserProfileCubit>()
                        .toggleInterest(interest, context);
                  },
                  selectedColor: const Color(0xffE3EEFF),
                  backgroundColor: Colors.grey.shade200,
                  labelStyle: TextStyle(
                    color:
                        isSelected ? Colors.black : AppColors.appButtonColors,
                  ),
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.appButtonColors
                        : Color.fromRGBO(156, 156, 156, 1),
                    width: 0.5,
                  ),
                );
              }).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: context
                          .watch<UserProfileCubit>()
                          .state
                          .userInterests
                          .length >=
                      3
                  ? () async {
                      context.read<UserProfileCubit>().logData();
                      context.read<UserProfileCubit>().updateProfile(context);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ConfirmationScreen()),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: AppColors.appButtonColors,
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
