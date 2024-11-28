import 'package:flutter/material.dart';
import 'package:inovact/core/utils/snackbar.dart';

class ShareProjectButton extends StatelessWidget {
  const ShareProjectButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        // Handle the selected option
        showSnackbar('Selected: $value', context);
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(value: 'Idea', child: Text('Idea')),
        PopupMenuItem(value: 'Thought', child: Text('Thought')),
        PopupMenuItem(value: 'Project', child: Text('Project')),
      ],
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Share a project',
              style: TextStyle(fontSize: 16.0, color: Colors.black),
            ),
            Icon(
              Icons.arrow_drop_down,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
