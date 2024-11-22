import 'package:flutter/material.dart';

class MembersScreen extends StatelessWidget {
  const MembersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Members')),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/shivam.jpg')),
            title: Text('Shivam K'),
            subtitle: Text('Admin'),
          ),
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/anshul.jpg')),
            title: Text('Anshul Soni'),
            subtitle: Text('Tech research analyst'),
          ),
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/pranay.jpg')),
            title: Text('Pranay Das'),
            subtitle: Text('Web Developer'),
          ),
          ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage('assets/divjot.jpg')),
            title: Text('Divjot Singh Arora'),
            subtitle: Text('AI researcher'),
          ),
        ],
      ),
    );
  }
}
