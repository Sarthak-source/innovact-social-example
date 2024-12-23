import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final int currentStep;
  final int numberOfSteps;

  const ProgressIndicatorWidget(
      {super.key, required this.currentStep, required this.numberOfSteps});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(numberOfSteps, (index) {
        return Container(
          width: ((context.width / 1.28) / (numberOfSteps)),
          height: 5,
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: (index) <= (currentStep-1)
                ? AppColors.appButtonColors
                : Color(0xffBDD8FF),
            borderRadius: BorderRadius.circular(10), // Adjust radius as needed
          ),
        );
      }),
    );
  }
}
