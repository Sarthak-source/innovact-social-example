import 'package:flutter/material.dart';
//EVERYTHING IS HARD-CODED
class ProjectInfo extends StatelessWidget {
  const ProjectInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Main app scaffold with an app bar and body
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1), // White background for the app bar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // Back button icon
          onPressed: () {
            // Navigate back to the previous page
            Navigator.pop(context);
          },
        ),
        actions: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1), // Light grey background for notifications
              borderRadius: BorderRadius.circular(22),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: Colors.black, // Black color for the notification icon
              ),
              onPressed: () {
                // Handle notifications action
              },
            ),
          ),
        ],
      ),
      body: ListView(
        children: [
          Card(
            color: Colors.white, // Card background color
            child: Padding(
              padding: const EdgeInsets.all(16.0), // Padding for card content
              child: Column(
                children: [
                  // Header row with avatar, user name, and actions
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2),
                        child: const CircleAvatar(
                          backgroundImage: AssetImage('assets/Ellipse 307.png'), // User's avatar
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
                            'Student • 13h', // User's status and time since posted
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const Spacer(), // Spacer to push buttons to the right
                      IconButton(
                        icon: const Icon(Icons.person_add, color: Colors.blue), // Connect button
                        onPressed: () {
                          // Handle connect action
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
                  // Project description section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tag for project type
                      Container(
                        padding: const EdgeInsets.fromLTRB(15, 4, 15, 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: const Color.fromRGBO(51, 168, 55, 1), // Green background for tag
                        ),
                        child: Text(
                          "ideation", // Project type
                          style: TextStyle(
                            fontSize: 15,
                            color: const Color.fromARGB(255, 255, 255, 255).withOpacity(1.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Project title with navigation
                      InkWell(
                        onTap: () {
                          // Navigate to the Projects page when text is clicked
                        },
                        child: const Text(
                          'Building pin-less UPI transaction app', // Project title
                          style: TextStyle(
                            fontSize: 16.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Project description
                      Text(
                        'Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      Text(
                        'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore ',
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      // Keywords section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Keywords", // Section title
                            style: TextStyle(
                              fontSize: 15,
                              color: const Color.fromARGB(255, 0, 0, 0).withOpacity(1.0),
                            ),
                          ),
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
                          Image.asset('assets/Vector.png'), // Another icon (possibly for share)
                          const Spacer(),
                          Row(
                            children: [
                              TextButton(
                                onPressed: () {
                                  // Handle join team action
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: const Color.fromRGBO(121, 124, 123, 1), // Background color for button
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.access_time), // Clock icon for request status
                                    SizedBox(width: 8),
                                    Text('Requested'), // Request status text
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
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
