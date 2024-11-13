// ignore_for_file: unused_import

import 'package:flutter/gestures.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/projectInfo/project_Info.dart';
import 'package:myapp/services/httpApiService.dart';

class ProjectsView extends StatefulWidget {
  const ProjectsView({super.key});

  @override
  State<ProjectsView> createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State<ProjectsView> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
     sample();
  }
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ProjectCard(), // Reusable project card widget
        ProjectCard(), // Another instance of ProjectCard
        // You can add more ProjectCard() widgets if needed

      ],
    );
  }

  Future<void> sample() async {
    await ApiService().fetchAllProject(context: context);
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white, // Card background color
      child: Padding(
        padding: const EdgeInsets.all(16.0), // Padding for card content
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row with user info
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  child: const CircleAvatar(
                    backgroundImage: AssetImage('assets/Ellipse 307.png'), // User avatar
                    radius: 23,
                  ),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sneha Das', // User's name
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      'Student • 13h', // User's status and time posted
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(), // Spacer to push buttons to the right
                IconButton(
                  icon: const Icon(Icons.person_add, color: Colors.blue), // Connect button
                  onPressed: () {
                    // Handle Connect action
                  },
                ),
                Text(
                  "Connect", // Connect button text
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 0, 132, 255).withOpacity(1.0),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Project description
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    // Navigate to the Projects page when text is clicked
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProjectInfo(),
                      ),
                    );
                  },
                  child: const Text(
                    'Building pin-less UPI transaction app', // Project title
                    style: TextStyle(
                      fontSize: 16.0,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                
                 RichText(
              text: TextSpan(
                text:
                    'Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure ',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                children: [
                  TextSpan(
                    text: '...see more',
                    style: TextStyle(color: Color.fromARGB(255, 0, 0, 0).withOpacity(0.8)),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(builder: (context) => SamplePage()),
                        // );
                      },
                  ),
                ],
              ),),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6.0, // Space between keyword chips
                      children: [
                        _buildKeywordChip('IOS Developer'),
                        _buildKeywordChip('Backend Engineer'),
                        _buildKeywordChip('Designer'),
                        _buildKeywordChip('Legal Head'),
                        _buildKeywordChip('Marketer'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Project image
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners for the image
                    child: Image.asset('assets/Rectangle 40427.png'), // Project image
                  ),
                ),
                const SizedBox(height: 16),

                // Like, comment, and join buttons
                Row(
                  children: [
                    Image.asset('assets/Vector1.png'), // Like icon
                    const SizedBox(width: 5),
                    const Text('15'), // Like count
                    const SizedBox(width: 9),
                    Image.asset('assets/Chat Round.png'), // Comment icon
                    const SizedBox(width: 5),
                    const Text('8'), // Comment count
                    const SizedBox(width: 8),
                    Image.asset('assets/Vector.png'), // Possibly share icon
                    const Spacer(),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            // Handle Join Team action
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: const Color.fromRGBO(16, 112, 255, 1), // Button background color
                          ),
                          child: Center(
                            child: Container(
                              width: 110, // Fixed width for button
                              padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                              child: Center(
                                child: Row(
                                  children: [
                                    Image.asset('assets/toProject.png'), // Join team icon
                                    const SizedBox(width: 8),
                                    const Text('Join team'), // Join team button text
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build keyword chips
  Widget _buildKeywordChip(String keyword) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4), // Padding for the chip
      margin: const EdgeInsets.all(2.5), // Margin around the chip
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(156, 156, 156, 1)), // Border color
        color: const Color.fromRGBO(248, 248, 248, 1), // Background color for chip
        borderRadius: BorderRadius.circular(20), // Rounded corners
      ),
      child: Text(
        keyword, // Keyword text
      ),
    );
  }
}
