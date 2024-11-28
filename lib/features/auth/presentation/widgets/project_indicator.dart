import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final int currentStep;

  const ProgressIndicatorWidget({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          width: 100,
          height: 5,
          margin: EdgeInsets.symmetric(horizontal: 4),
          color: index < currentStep ? AppColors.appButtonColors : Color(0xffBDD8FF),
        );
      }),
    );
  }
}
