import 'package:flutter/material.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final int currentStep;

  const ProgressIndicatorWidget({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return Container(
          width: 50,
          height: 4,
          margin: EdgeInsets.symmetric(horizontal: 4),
          color: index < currentStep ? Colors.blue : Colors.grey.shade300,
        );
      }),
    );
  }
}
