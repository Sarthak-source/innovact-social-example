import 'package:flutter/material.dart';

class RequestsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Requests')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
            title: Text('Shivam K'),
            subtitle: Text('Student'),
            trailing: Icon(Icons.check_circle, color: Colors.green),
          ),
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
            title: Text('Shivam K'),
            subtitle: Text('Entrepreneur'),
            trailing: Icon(Icons.check_circle, color: Colors.green),
          ),
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
            title: Text('Shivam K'),
            subtitle: Text('Mentor'),
            trailing: Icon(Icons.cancel, color: Colors.red),
          ),
        ],
      ),
    );
  }
}
