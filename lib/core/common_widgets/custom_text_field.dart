import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final bool showToggleIcon;
  final ValueNotifier<bool>? visibilityNotifier;
  final VoidCallback? toggleVisibility;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.showToggleIcon = false,
    this.visibilityNotifier,
    this.toggleVisibility,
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
                obscureText: obscureText && !(visibilityNotifier?.value ?? true),
                decoration: InputDecoration(
                  hintText: hintText,
                  filled: true,
                  fillColor: (hasFocus|| controller.text!='')  ? const Color(0xffEFF8FF) : Colors.white,
                  suffixIcon: showToggleIcon && visibilityNotifier != null
                      ? ValueListenableBuilder<bool>(
                          valueListenable: visibilityNotifier!,
                          builder: (context, isVisible, child) {
                            return IconButton(
                              icon: Icon(
                                isVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: toggleVisibility,
                            );
                          },
                        )
                      : null,
                  focusedBorder:  OutlineInputBorder(
                    borderSide: BorderSide(color: AppColors.appButtonColors, width: 1,),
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
              );
            },
          ),
        ),
      ],
    );
  }
}
