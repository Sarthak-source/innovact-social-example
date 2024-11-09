import 'package:flutter/material.dart';

class EditSkill extends StatefulWidget {
  const EditSkill({super.key});

  @override
  State<EditSkill> createState() => _EditSkillState();
}

class _EditSkillState extends State<EditSkill> {
  @override
  Widget build(BuildContext context) {
      return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black, fontSize: 24),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: const [
                      Icon(Icons.monetization_on, color: Colors.black, size: 18),
                      SizedBox(width: 4),
                      Text('110', style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                Icon(Icons.settings, color: Colors.black),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Bio',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          TextField(
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Describe about your background',
              hintStyle: TextStyle(color: Colors.grey),
              counterText: '0/500',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Education',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.close, color: Colors.red),
              TextField(
                decoration: InputDecoration(
                  hintText: 'B.Tech, CSE, 2025',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          ListTile(
            leading: Icon(Icons.error_outline, color: Colors.red),
            title: Text('IIT Kharagpur, BTech, CSE, 2025'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Location',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.close, color: Colors.red),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Delhi, India',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          ListTile(
            leading: Icon(Icons.error_outline, color: Colors.red),
            title: Text('New Delhi, India'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Socials',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.close, color: Colors.red),
              TextField(
                decoration: InputDecoration(
                  hintText: 'https://www.link.com',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.facebook, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.linked_camera, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.link, color: Colors.grey),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.close, color: Colors.red),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Save'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
 
  }
}