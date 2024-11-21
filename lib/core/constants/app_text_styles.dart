import 'package:flutter/widgets.dart';

abstract class AppTextStyles {
  static TextStyle styleLight12(BuildContext context,
      {double? fontSize,
      Color? color,
      bool underLine = false,
      FontWeight? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize: getResponsiveFontSize(context, fontSize: fontSize ?? 12),
        fontFamily: 'Roboto', // Changed to Roboto
        fontWeight: fontWeight ?? FontWeight.w300,
        decoration: underLine ? TextDecoration.underline : null,
        decorationColor: color);
  }

  static TextStyle styleLight14(BuildContext context,
      {double? fontSize,
      Color? color,
      bool underLine = false,
      FontWeight? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize: getResponsiveFontSize(context, fontSize: fontSize ?? 14),
        fontFamily: 'Roboto', // Changed to Roboto
        fontWeight: fontWeight ?? FontWeight.w300,
        decoration: underLine ? TextDecoration.underline : null,
        decorationColor: color);
  }

  static TextStyle styleRegular12(BuildContext context,
      {double? fontSize,
      Color? color,
      bool underLine = false,
      FontWeight? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize: getResponsiveFontSize(context, fontSize: fontSize ?? 12),
        fontFamily: 'Roboto', // Changed to Roboto
        fontWeight: fontWeight ?? FontWeight.w400,
        decoration: underLine ? TextDecoration.underline : null,
        decorationColor: color);
  }

  static TextStyle styleRegular14(BuildContext context,
      {double? fontSize,
      Color? color,
      bool underLine = false,
      FontWeight? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize: getResponsiveFontSize(context, fontSize: fontSize ?? 14),
        fontFamily: 'Roboto', // Changed to Roboto
        fontWeight: fontWeight ?? FontWeight.w400,
        decoration: underLine ? TextDecoration.underline : null,
        decorationColor: color);
  }

  static TextStyle styleMedium12(BuildContext context,
      {double? fontSize,
      Color? color,
      bool underLine = false,
      FontWeight? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize: getResponsiveFontSize(context, fontSize: fontSize ?? 12),
        fontFamily: 'Roboto', // Changed to Roboto
        fontWeight: fontWeight ?? FontWeight.w500,
        decoration: underLine ? TextDecoration.underline : null,
        decorationColor: color);
  }

  static TextStyle styleMedium14(BuildContext context,
      {double? fontSize,
      Color? color,
      bool underLine = false,
      FontWeight? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize: getResponsiveFontSize(context, fontSize: fontSize ?? 14),
        fontFamily: 'Roboto', // Changed to Roboto
        fontWeight: fontWeight ?? FontWeight.w500,
        decoration: underLine ? TextDecoration.underline : null,
        decorationColor: color);
  }

  static TextStyle styleRegular20(BuildContext context, {Color? color}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 20),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle styleRegular10(BuildContext context, {Color? color}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 10),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle styleBold20(BuildContext context, {Color? color}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 20),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle styleRegular16(BuildContext context,
      {Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 16),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: fontWeight ?? FontWeight.normal,
    );
  }

  static TextStyle styleBold32(BuildContext context,
      {Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 32),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: fontWeight ?? FontWeight.bold,
    );
  }

  static TextStyle styleBold36(BuildContext context,
      {Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 36),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: fontWeight ?? FontWeight.bold,
    );
  }

  static TextStyle styleBold24(BuildContext context, {Color? color}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 24),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle styleRegular18(BuildContext context,
      {Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 18),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: fontWeight ?? FontWeight.normal,
    );
  }

  static TextStyle styleMedium18(BuildContext context,
      {Color? color, FontWeight? fontWeight}) {
    return TextStyle(
      color: color,
      fontSize: getResponsiveFontSize(context, fontSize: 18),
      fontFamily: 'Roboto', // Changed to Roboto
      fontWeight: fontWeight ?? FontWeight.w500,
    );
  }
}

double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
  final double scaleFactor = getScaleFactor(context);
  final double responsiveFontSize = fontSize * scaleFactor;

  final double lowerLimit = fontSize * .8;
  final double upperLimit = fontSize * 1.2;
  return responsiveFontSize.clamp(lowerLimit, upperLimit).floorToDouble();
}

double getScaleFactor(BuildContext context) {
  final double width = MediaQuery.of(context).size.width;
  const double minWidth = 550; // Minimum width for scaling
  const double maxWidth = 1920; // Maximum width for scaling

  // Calculate a normalized value between 0 and 1 based on width
  final double normalizedWidth = (width - minWidth) / (maxWidth - minWidth);

  // Use lerp to interpolate between scale factors for different ranges
  final double scaleFactorB =
      width / 1000; // Scale factor for medium screens (around 700)
  final double scaleFactorC = width / 1920; // Scale factor for large screens

  // Interpolate between B and C for smoother transition
  final double lerpedScaleFactor =
      lerp(scaleFactorB, scaleFactorC, normalizedWidth);

  return lerpedScaleFactor;
}

double lerp(double a, double b, double t) {
  return (1.0 - t) * a + t * b;
}
