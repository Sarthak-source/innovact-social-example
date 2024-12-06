import 'package:flutter/material.dart';

void showEmailVerificationDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Email Verification Required'),
        content: Text(
          'Your email needs to be verified. Please check your inbox for the verification email and follow the instructions.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: Text('OK'),
          ),
        ],
      );
    },
  );
}
