import 'package:flutter/material.dart';

class EditContainer extends StatelessWidget {
  final Widget child; // This will allow passing any content inside the container.

  const EditContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // Background color
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ), // Rounded corners
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.2), // Top shadow with higher opacity
              offset: const Offset(0, -4), // Shadow on top (negative y-axis)
              blurRadius: 4, // Smoother top shadow
              spreadRadius: 1, // Slight spread on top
            ),
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1), // Lighter shadow on sides
              offset: const Offset(-2, 0), // Shadow on the left side
              blurRadius: 2, // Smoother left shadow
              spreadRadius: 1, // Slight spread for the sides
            ),
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1), // Same shadow for the right side
              offset: const Offset(2, 0), // Shadow on the right side
              blurRadius: 2,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 20),
          child: child,
        ), // Embed passed content here
      ),
    );
  }
}
