import 'package:flutter/material.dart';

class DocumentsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Documents')),
      body: Column(
        children: [
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.attach_file),
            label: Text('Add attachment'),
          ),
          ListTile(
            leading: CircularProgressIndicator(value: 0.59),
            title: Text('Pitch_deck4.pdf'),
            subtitle: Text('30 MB / 74 MB'),
            trailing: Icon(Icons.close),
          ),
          ListTile(
            leading: Icon(Icons.file_copy),
            title: Text('Contentplan.doc'),
            subtitle: Text('12 KB'),
            trailing: Icon(Icons.cloud_upload),
          ),
          ListTile(
            leading: Icon(Icons.image),
            title: Text('Picture_ss90.jpeg'),
            subtitle: Text('5.2 MB'),
            trailing: Icon(Icons.cloud_upload),
          ),
        ],
      ),
    );
  }
}
