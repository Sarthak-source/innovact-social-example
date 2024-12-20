import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgIconWidget extends StatelessWidget {
  final String assetName; // Path to the SVG asset
  final double size; // Size of the icon
  final Color color; // Color to filter the SVG icon
  final BlendMode blendMode;
  final bool filterColor;
  final void Function()? onTap;

  const SvgIconWidget(
      {super.key,
      required this.assetName,
      this.size = 24.0,
      this.onTap,
      this.color = Colors.black, // Default color is black
      this.blendMode = BlendMode.srcIn,
      this.filterColor = true});

  @override
  Widget build(BuildContext context) {
    return filterColor
        ? ColorFiltered(
            colorFilter: ColorFilter.mode(
              color, // Apply the color filter to the icon
              blendMode, // Ensures the color replaces the original icon color
            ),
            child: svgMethod(),
          )
        : svgMethod();
  }

  GestureDetector svgMethod() {
    return GestureDetector(
      onTap: onTap,
      child: SvgPicture.asset(
        assetName,
        width: size,
        height: size,
      ),
    );
  }
}
