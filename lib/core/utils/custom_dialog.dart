import 'package:flutter/material.dart';

void showCustomDialog(BuildContext context, String title, String message) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Rounded corners for elegance
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 18, // Medium title size
          color: Colors.black87,
        ),
      ),
      content: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontSize: 15, // Smaller, tidy font for content
          color: Colors.grey[700],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            "OK",
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Colors.blue, // Accent color for the button
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}



