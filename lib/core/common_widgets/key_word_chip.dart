import 'package:flutter/material.dart';

class BuildKeywordChip extends StatelessWidget {
  const BuildKeywordChip({
    super.key,
    required this.keyword,
  });

  final String keyword;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4), // Padding for the chip
      margin: const EdgeInsets.all(2.5), // Margin around the chip
      decoration: BoxDecoration(
        
        border: Border.all(
          width: 0.5,
            color: const Color.fromRGBO(156, 156, 156, 1)), // Border color
        color:
            const Color.fromRGBO(248, 248, 248, 1), // Background color for chip
        borderRadius: BorderRadius.circular(20), // Rounded corners
      ),
      child: Text(
        keyword, // Keyword text
        style: TextStyle(fontSize: 12,fontWeight: FontWeight.w300,color: Colors.black),
      ),
    );
  }
}
