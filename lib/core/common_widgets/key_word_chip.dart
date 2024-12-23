import 'package:flutter/material.dart';

class BuildKeywordChip extends StatelessWidget {
  const BuildKeywordChip({
    super.key,
    required this.keyword,
    this.onDelete,
  });

  final String keyword;
  final VoidCallback? onDelete; // Optional callback for the "X" button

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none, // Allows the "X" to overlap the container
      children: [
        // The main chip container
        Container(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 4), // Padding for the chip
          margin: const EdgeInsets.all(2.5), // Margin around the chip
          decoration: BoxDecoration(
            border: Border.all(
              width: 0.5,
              color: const Color.fromRGBO(156, 156, 156, 1), // Border color
            ),
            color: const Color.fromRGBO(248, 248, 248, 1), // Background color
            borderRadius: BorderRadius.circular(20), // Rounded corners
          ),
          child: keyword.length<15? Text(
            keyword,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              color: Colors.black,
            ),
          ):SizedBox(
            width: 60,
            child: Text(
            keyword,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w300,
              color: Colors.black,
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
