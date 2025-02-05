import 'dart:developer';

import 'package:flutter/material.dart';

class BuildKeywordChip extends StatelessWidget {
  const BuildKeywordChip({
    super.key,
    required this.keyword,
    this.onDelete,
    this.textColor = Colors.black,
    this.borderColor = const Color(0xFFEAEAEA),
    this.backgroundColor = const Color(0xFFF8F8F8),
  });

  final String keyword;
  final VoidCallback? onDelete; // Optional callback for the "X" button
  final Color textColor;
  final Color borderColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none, // Allows the "X" to overlap the container
      children: [
        // The main chip container
        Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xFFF8F8F8)),
          child: Padding(
            padding:
                const EdgeInsets.only(left: 10, right: 10, top: 3, bottom: 3),
            child: Text(
              keyword,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
        // Positioned "X" icon
        if (onDelete != null)
          Positioned(
            top: -5, // Adjust to position the "X" above the chip
            right: -2, // Adjust to position the "X" outside the chip
            child: GestureDetector(
              onTap: onDelete,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red, // Background color for the "X"
                ),
                child: const Icon(
                  Icons.close,
                  size: 12,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
