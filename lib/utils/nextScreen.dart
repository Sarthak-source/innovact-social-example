

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/utils/snackbar.dart';

import '../services/apiServices/userServices.dart';
import '../services/httpErrorHandler.dart';

Future<void> nextScreen({
  required BuildContext context,
  required Map<String, dynamic> userData,
  required Widget nextScreen, // Widget to navigate to
  required String message, // Success message to display
}) async {
  http.Response response = await UserServices.updateUser(userData);
  if (context.mounted) {
    httpErrorHandle(
      res: response,
      context: context,
      onSuccess: () {
        showSnackbar(message, context); // Display the custom message
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return nextScreen; // Navigate to the specified screen
        }));
      },
    );
  }
}
