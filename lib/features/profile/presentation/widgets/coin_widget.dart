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
    //TODO: MAKE THIS RESPONSIVE FOR LONG TEXT

    return SizedBox(
      width: 120, // Adjust width based on design
      height: 30, // Adjust height based on design
      child: Stack(
        clipBehavior: Clip.none, // Allow the coin to overflow the container
        children: [
          // Gradient container for the label
          Container(
            height: 30,
            width: 88,
            margin: const EdgeInsets.only(left: 15), // Push gradient to the right
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                    Color(0xffFFE65B), // End color
                  Color(0xffFFC300), // Start color
                
                ],
                begin: Alignment.centerLeft, // Gradient direction
                end: Alignment.centerRight, // Gradient direction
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
            top: -8, // Slightly raise the coin for better overlap
            left: 22, // Position the coin to overlap the gradient
            child: SvgPicture.asset(
              iconPath,
              width: 42, // Adjust size to fit the design
              height: 42,
            ),
          ),
        ],
      ),
    );
  }
}
