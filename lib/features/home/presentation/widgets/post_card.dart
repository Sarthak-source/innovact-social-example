import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/join_team_button.dart';
import 'package:myapp/features/home/presentation/widgets/key_word_chip.dart';
import 'package:myapp/features/home/presentation/widgets/project_info.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key});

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
                    backgroundImage:
                        AssetImage('assets/Ellipse 307.png'), // User avatar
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
                  icon: const Icon(Icons.person_add,
                      color: Colors.blue), // Connect button
                  onPressed: () {
                    // Handle Connect action
                  },
                ),
                Text(
                  "Connect", // Connect button text
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color:
                        const Color.fromARGB(255, 0, 132, 255).withOpacity(1.0),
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
                Text(
                  'Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                Text(
                  "...see more", // See more text
                  style: TextStyle(
                    color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Keywords", // Section title for keywords
                      style: TextStyle(
                        fontSize: 15,
                        color:
                            const Color.fromARGB(255, 0, 0, 0).withOpacity(1.0),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6.0, // Space between keyword chips
                      children: [
                        BuildKeywordChip(keyword: 'IOS Developer'),
                        BuildKeywordChip(keyword: 'Backend Engineer'),
                        BuildKeywordChip(keyword: 'Designer'),
                        BuildKeywordChip(keyword: 'Legal Head'),
                        BuildKeywordChip(keyword: 'Marketer'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),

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
                    JoinTeamButton()
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
