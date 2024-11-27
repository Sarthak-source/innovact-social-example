import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void showSnackbar(String content, BuildContext context, {bool useToast = true}) {
  if (useToast) {
    Fluttertoast.showToast(
      msg: content,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: const Color.fromARGB(255, 208, 220, 253),
      textColor: Colors.black,
      fontSize: 16.0,
    );
  } else if (context.mounted) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        dismissDirection: DismissDirection.endToStart,
        backgroundColor: const Color.fromARGB(255, 208, 220, 253),
        content: Text(
          content,
          style: const TextStyle(color: Colors.black),
        ),
      ),
    );
  }
}
