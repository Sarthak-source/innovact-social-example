import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CoinWidget extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onPressed;

  const CoinWidget({
    super.key,
    required this.iconPath,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120, // Adjust width based on design
      height: 30, // Adjust height based on design
      child: Stack(
        clipBehavior: Clip.none, // Allow the coin to overflow the container
        children: [
          // Gradient container for the label
          Container(
            height: 30,
            width: 80,
            margin: const EdgeInsets.only(left: 20), // Push gradient to the right
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xffFFC300), // Start color
                  Color(0xffFFE65B), // End color
                ],
                begin: Alignment.topLeft, // Gradient direction
                end: Alignment.bottomRight, // Gradient direction
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10, right: 8), // Adjust label padding
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.brown, // Match text color from your design
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          // Positioned coin (SVG)
          Positioned(
            top: -5, // Slightly raise the coin for better overlap
            left: 25, // Position the coin to overlap the gradient
            child: SvgPicture.asset(
              iconPath,
              width: 38, // Adjust size to fit the design
              height: 38,
            ),
          ),
        ],
      ),
    );
  }
}
