// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/projectInfo/projectInfo.dart';

///home/user/myapp/lib/assets/a.jpg
class ProjectsView extends StatefulWidget {
  const ProjectsView({super.key});

  @override
  State<ProjectsView> createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State<ProjectsView> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ProjectCard(),
        ProjectCard(),
        // You can reuse ProjectCard for the project section
        // Add more ProjectCard() widgets if needed
      ],
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      // elevation: 2.0,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(12.0),
      // ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  child: const CircleAvatar(
                    backgroundImage: AssetImage('assets/Ellipse 307.png'),
                    radius: 23,
                  ),
                ),

                // Container(
                //     padding: EdgeInsets.all(2), // Border width
                //     decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                //     child: ClipOval(
                //         child: SizedBox.fromSize(
                //             size: Size.fromRadius(20), // Image radius
                //             child:Image(image:  AssetImage('assets/a.jpg' ) )
                //         ),
                //     ),
                // ),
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
                    // Handle Connect action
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

            // Project description
            Container(
              
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      // Navigate to the Projects page when text is clicked
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ProjectInfo()),
                      );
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
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  Text(
                    "...see more",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 0, 0, 0)
                            .withOpacity(0.8)),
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
                          _buildKeywordChip('IOS  Developer'),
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
                              // Handle Join Team action
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor:
                                  const Color.fromRGBO(16, 112, 255, 1),
                            ),
                            child: Center(
                              child: Container(
                                width: 110,
                                padding: EdgeInsets.fromLTRB(12, 0, 12, 0),
                                child: Center(
                                  child: Row(
                                    children: [
                                      //Icon(Icons.arrow_circle_right),
                                      Image.asset('assets/toProject.png'),
                                      const SizedBox(width: 8),
                                      const Text('Join team'),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
        (keyword),
      ),
    );
  }
}
