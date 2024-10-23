import 'package:flutter/material.dart';

class ProjectInfo extends StatelessWidget {
  const ProjectInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Main app scaffold with an app bar and body
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Navigate back to the previous page
            Navigator.pop(context);
          },
        ),
        actions: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
                color: const Color.fromRGBO(242, 242, 242, 1),
                borderRadius: BorderRadius.circular(22)),
            child: IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: Colors.black,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: ListView(children: [
        Card(
          color: Colors.white,
          // Card to display project info
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Header row with avatar, user name, and actions
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      child: const CircleAvatar(
                        backgroundImage: AssetImage('assets/Ellipse 307.png'),
                        radius: 23,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sneha Das',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          'Student • 13h',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.person_add, color: Colors.blue),
                      onPressed: () {
                        // Handle connect action
                      },
                    ),
                    Text(
                      "Connect",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 0, 132, 255)
                              .withOpacity(1.0)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Project description section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(15, 4, 15, 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color.fromRGBO(51, 168, 55, 1),
                      ),
                      child: Text(
                        "ideation",
                        style: TextStyle(
                            fontSize: 15,
                            color: const Color.fromARGB(255, 255, 255, 255)
                                .withOpacity(1.0)),
                      ),
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: () {
                        // Navigate to the Projects page when text is clicked
                      },
                      child: const Text(
                        'Building pin-less UPI transaction app',
                        style: TextStyle(
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure',
                      style:
                          TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    Text(
                      'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore ',
                      style:
                          TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Keywords",
                          style: TextStyle(
                              fontSize: 15,
                              color: const Color.fromARGB(255, 0, 0, 0)
                                  .withOpacity(1.0)),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6.0,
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
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset('assets/Rectangle 40427.png')),
                    ),
                    const SizedBox(height: 16),
                    // Like, comment, and join buttons
                    Row(
                      children: [
                        Image.asset('assets/Vector1.png'),
                        const SizedBox(width: 5),
                        const Text('15'),
                        const SizedBox(width: 9),
                        Image.asset('assets/Chat Round.png'),
                        const SizedBox(width: 5),
                        const Text('8'),
                        const SizedBox(width: 8),
                        Image.asset('assets/Vector.png'),
                        const Spacer(),
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                // Handle join team action
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor:
                                    const Color.fromRGBO(121, 124, 123, 1),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.access_time),
                                  // Image.asset('assets/toProject.png'),
                                  SizedBox(width: 8),
                                  Text('Requested'),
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
      ]),
    );
  }

  Widget _buildKeywordChip(String keyword) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
      margin: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(156, 156, 156, 1)),
        color: const Color.fromRGBO(248, 248, 248, 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        keyword,
      ),
    );
  }
}
