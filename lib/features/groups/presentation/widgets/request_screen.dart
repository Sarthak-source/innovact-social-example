import 'package:flutter/material.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading:
              CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
          title: Text('Shivam K'),
          subtitle: Text('Student'),
          trailing: Icon(Icons.check_circle, color: Colors.green),
        ),
        ListTile(
          leading:
              CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
          title: Text('Shivam K'),
          subtitle: Text('Entrepreneur'),
          trailing: Icon(Icons.check_circle, color: Colors.green),
        ),
        ListTile(
          leading:
              CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
          title: Text('Shivam K'),
          subtitle: Text('Mentor'),
          trailing: Icon(Icons.cancel, color: Colors.red),
        ),
      ],
    );
  }
}
