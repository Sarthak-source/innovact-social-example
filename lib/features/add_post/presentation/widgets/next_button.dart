import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';

class NextButton extends StatelessWidget {
  final void Function()? onPressed;

  const NextButton({
    super.key,
    required this.onPressed, // Store the onPressed callback
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.appButtonColors,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
      onPressed: onPressed, // Use the onPressed callback here
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: const Text("Next"),
      ),
    );
  }
}
