import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Trial9 extends StatefulWidget {
  const Trial9({super.key});

  @override
  _Trial9State createState() => _Trial9State();
}

class _Trial9State extends State<Trial9> with SingleTickerProviderStateMixin {
  final ImagePicker _picker = ImagePicker();
  XFile? _image;

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = pickedFile;
      });
    }
  }

  int coins = 110; // Initial coins count

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              // Navigate back to the previous page
              Navigator.pop(context);
            },
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text('Profile', style: TextStyle(color: Colors.black)),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.grey),
              onPressed: () {},
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              child: Text('hi'),
            ),
            Container(
              child: Column(
                children: [
                  Stack(
                    children: [
                      Center(
                        child: Stack(
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: _image != null
                                  ? FileImage(File(_image!.path))
                                  : AssetImage('assets/Vector1.png')
                                      as ImageProvider,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 5,
                              child: GestureDetector(
                                onTap: _pickImage,
                                child: CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Colors.blue,
                                  child: Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 15,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      Positioned(
                        top: 0,
                        right: -90,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.monetization_on,
                                  color: Colors.white),
                              const SizedBox(width: 5),
                              Text(
                                '$coins',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Rahul Kumar',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Entrepreneur',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '152 connections | 04 teams',
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        coins += 500; // Increase coins by 500 when clicked
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Earn +500 coins'),
                  ),
                ],
              ),
            ),
            TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: [
                Tab(text: 'About'),
                Tab(text: 'Projects'),
                Tab(text: 'Ideas'),
                Tab(text: 'Thoughts'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _AboutScreen(),
                  _ProjectsScreen(),
                  _IdeasScreen(),
                  _ThoughtsScreen(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// About Screen Widget
class _AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'About me',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.grey),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.coffee, color: Colors.grey),
              SizedBox(width: 10),
              Icon(Icons.linked_camera, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium...',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Icon(Icons.school, color: Colors.grey),
              SizedBox(width: 8),
              Text('Btech, CSE, 2025'),
            ],
          ),
          const Row(
            children: [
              Icon(Icons.location_on, color: Colors.grey),
              SizedBox(width: 8),
              Text('Kolkata, India'),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Skills',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.grey),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildSkillLevel('Advanced', ['NodeJS', 'MongoDB'], 0.8),
          const SizedBox(height: 10),
          _buildSkillLevel('Intermediate', ['Figma'], 0.5),
          const SizedBox(height: 10),
          _buildSkillLevel('Just started', ['Cloudflare', 'NLP'], 0.2),
        ],
      ),
    );
  }

  Widget _buildSkillLevel(String level, List<String> skills, double progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          level,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: progress,
          color: Colors.blue,
          backgroundColor: Colors.blue[100],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8.0,
          children: skills
              .map((skill) => Chip(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    label: Text(skill),
                    backgroundColor: const Color(0xffe0f7fa),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

// Placeholder for Projects Screen
class _ProjectsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Projects Screen',
        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
      ),
    );
  }
}

// Placeholder for Ideas Screen
class _IdeasScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Ideas Screen',
        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
      ),
    );
  }
}

// Placeholder for Thoughts Screen
class _ThoughtsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Thoughts Screen',
        style: TextStyle(fontSize: 18, color: Colors.grey[700]),
      ),
    );
  }
}
