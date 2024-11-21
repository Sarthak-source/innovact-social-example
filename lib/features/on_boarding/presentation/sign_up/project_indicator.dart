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
          width: MediaQuery.sizeOf(context).width/3-30,
          height: 5,
          decoration: BoxDecoration(
            color: index < currentStep ? Color(0xff1070FF) : Color(0xffBDD8FF),
            borderRadius: BorderRadius.circular(5)
          ),
          margin: EdgeInsets.symmetric(horizontal: 4),
          
        );
      }),
    );
  }
}
