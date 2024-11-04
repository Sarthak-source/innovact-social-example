import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Trial extends StatefulWidget {
  const Trial({super.key});

  @override
  _TrialState createState() => _TrialState();
}

class _TrialState extends State<Trial> {
  var data;
  Future<void> getUserApi() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if (response.statusCode == 200) {
      data = jsonDecode(response.body.toString());
    } else {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Api Course'),
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getUserApi(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text('Loading');
                } else {
                  return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            ReusbaleRow(
                              title: 'name',
                              value: data[index]['name'].toString(),
                            ),
                           
                          ],
                        );
                      });
                }
              },
            ),
          )
        ],
      ),
    );
  }
}

class ReusbaleRow extends StatelessWidget {
  String title, value;
  ReusbaleRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Container(
                  child: Padding(
                    padding:
                        const EdgeInsets.all(16.0), // Padding for card content
                    child: Column(
                      children: [
                        // Header row with avatar, user name, and actions
                        Row(
                          children: [
                           
                            
                             Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  value, // User's name
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  title, // User's status and time since posted
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                           
                            IconButton(
                              icon: const Icon(Icons.person_add,
                                  color: Colors.blue), // Connect button
                              onPressed: () {
                                // Handle connect action
                              },
                            ),
                            Text(
                              title, // Connect button text
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 0, 132, 255)
                                    .withOpacity(1.0),
                              ),
                            ),
                          ],
                        ),
                    
                        // Project description section
                      ],
                    ),
                  ),
                ),
               
              ],
            ),
            
          ],
        ),
      ),
    );
  }
}

Widget _buildKeywordChip(String keyword) {
  return Container(
    padding: const EdgeInsets.fromLTRB(8, 4, 8, 4), // Padding for the chip
    margin: const EdgeInsets.all(2.5), // Margin around the chip
    decoration: BoxDecoration(
      border: Border.all(
          color: const Color.fromRGBO(156, 156, 156, 1)), // Border color
      color:
          const Color.fromRGBO(248, 248, 248, 1), // Background color for chip
      borderRadius: BorderRadius.circular(20), // Rounded corners
    ),
    child: Text(
      keyword, // Keyword text
    ),
  );
}
