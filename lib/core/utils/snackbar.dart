import 'package:flutter/material.dart';

void showSnackbar(String content, BuildContext context) {
  if(context.mounted){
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
