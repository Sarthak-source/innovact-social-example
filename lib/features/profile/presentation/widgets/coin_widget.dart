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
    return LayoutBuilder(
      builder: (context, constraints) {
        // Estimate width based on text length and font size
        double textWidth = _calculateTextWidth(label, TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ));
        double totalWidth = textWidth + 55; // Add padding and icon space

        return SizedBox(
          height: 30,
           // Set width dynamically
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Gradient container for the label
              Container(
                height: 30,
                width: totalWidth,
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
                  padding: const EdgeInsets.only(left: 10, right: 8),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      label,
                      style: TextStyle(
                        color: Colors.brown,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
              // Positioned coin (SVG)
              Positioned(
                top: -8,
                left: 18,
                child: SvgPicture.asset(
                  iconPath,
                  width: 42,
                  height: 42,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _calculateTextWidth(String text, TextStyle style) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout(minWidth: 0, maxWidth: double.infinity);

    return textPainter.size.width;
  }
}
