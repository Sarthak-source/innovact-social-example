import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final bool showToggleIcon;
  final int? maxLines;
  final int? maxLength;
  final VoidCallback? toggleVisibility;

  // New property for keyboard type
  final TextInputType keyboardType;
  final int minLength;  // Minimum length for the text input

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.showToggleIcon = false,
    this.toggleVisibility,
    this.maxLines,
    this.maxLength, // Optional: max length can still be passed
    this.keyboardType = TextInputType.text, // Default to text if not specified
    this.minLength = 20,  // Default minimum length to 20
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xff5A5961)),
        ),
        const SizedBox(height: 8),
        Focus(
          child: Builder(
            builder: (BuildContext context) {
              final bool hasFocus = Focus.of(context).hasFocus;
              return TextField(
                controller: controller,
                obscureText: obscureText,
                maxLines: obscureText ? 1 : maxLines,
                maxLength: maxLength, // Limit to maxLength
                keyboardType: keyboardType,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: TextStyle(
                      color: Color(0xFF93919E),
                      fontSize: 16,
                      fontWeight: FontWeight.w400),
                  filled: true,
                  fillColor: (hasFocus || controller.text != '')
                      ? const Color(0xffEFF8FF)
                      : Colors.white,
                  suffixIcon: showToggleIcon
                      ? IconButton(
                          icon: Icon(
                            obscureText
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: toggleVisibility,
                        )
                      : null,
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.appButtonColors, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                // Add validation for minLength here
                onChanged: (text) {
                  if (text.length < minLength) {
                    // You can show a warning here or disable a submit button
                  }
                },
              );
            },
          ),
        ),
        // Show error message if the text is less than the minimum length
        // if (controller.text.length < minLength)
        //   Padding(
        //     padding: const EdgeInsets.only(top: 8),
        //     child: Text(
        //       'Minimum length should be $minLength characters.',
        //       style: TextStyle(color: Colors.red, fontSize: 12),
        //     ),
        //   ),
      ],
    );
  }
}
