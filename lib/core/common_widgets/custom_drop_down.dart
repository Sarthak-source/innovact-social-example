import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';

class CustomDropdown extends StatelessWidget {
  final String label;
  final String hint;
  final String? selectedValue;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.hint,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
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
              return DropdownButtonFormField<String>(
                alignment: Alignment.centerRight,
                hint: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      hint,
                      style: TextStyle(
                          color: Color(0xFF93919E),
                          fontSize: 16,
                          fontWeight: FontWeight.w400),
                    )),

                isExpanded: true,
                value: selectedValue,
                items: items.map((degree) {
                  return DropdownMenuItem(
                    value: degree,
                    child: Text(degree),
                  );
                }).toList(),
                onChanged: onChanged,
                //alignment: AlignmentDirectional.center,
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  //hintText: "Select your degree",
                  //contentPadding: const EdgeInsets.only(bottom: 32.0,left: 8,top: 8),
                  //conte

                  filled: true,
                  fillColor: hasFocus ? const Color(0xffEFF8FF) : Colors.white,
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
              );
            },
          ),
        ),
      ],
    );
  }
}
