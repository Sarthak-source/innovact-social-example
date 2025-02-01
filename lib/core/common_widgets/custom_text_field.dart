import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inovact/core/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final bool showToggleIcon;
  final int? maxLines;
  final TextStyle labelStyle;
  final int? maxLength;
  final VoidCallback? toggleVisibility;
  final String? Function(String?)? validator;

  // New property for keyboard type
  final TextInputType keyboardType;
  final int minLength; // Minimum length for the text input

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.showToggleIcon = false,
    this.toggleVisibility,
    this.maxLines,
    this.validator,
    this.maxLength, // Optional: max length can still be passed
    this.keyboardType = TextInputType.text, // Default to text if not specified
    this.minLength = 20,
    this.labelStyle = const TextStyle(
        color: Color(0xff5A5961)), // Default minimum length to 20
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: labelStyle,
        ),
        const SizedBox(height: 8),
        Focus(
          child: Builder(
            builder: (BuildContext context) {
              final bool hasFocus = Focus.of(context).hasFocus;
              return TextFormField(
                
                validator: validator,
                controller: controller,
                obscureText: obscureText,
                maxLines: obscureText ? 1 : maxLines,
                maxLength: maxLength, // Limit to maxLength
                keyboardType: keyboardType == TextInputType.number
                    ? TextInputType.numberWithOptions(
                        decimal: true) // For numbers with decimal
                    : keyboardType,

                inputFormatters: keyboardType == TextInputType.number
                    ? [FilteringTextInputFormatter.digitsOnly]
                    : null,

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
                onChanged: (text) {
                  if (text.length < minLength) {
                    // Handle minLength validation
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
