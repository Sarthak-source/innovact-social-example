import 'package:flutter/material.dart';

class ChatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Chats')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Card(
                  child: Column(
                    children: [
                      Image.asset('assets/cat.jpg'),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('Look what I built this week'),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  title: Text('Can I come over?'),
                  subtitle: Text('Of course, let me know if you’re on your way'),
                ),
                ListTile(
                  title: Align(
                    alignment: Alignment.centerRight,
                    child: Text('K, I’m on my way', textAlign: TextAlign.right),
                  ),
                  subtitle: Align(
                    alignment: Alignment.centerRight,
                    child: Text('16:50 - Read', textAlign: TextAlign.right),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Good morning...',
                prefixIcon: Icon(Icons.add),
                border: OutlineInputBorder(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



