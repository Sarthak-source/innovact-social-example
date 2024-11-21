// ignore_for_file: unused_import

import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/core/models/project_model.dart';
import 'package:myapp/core/services/http_api_service.dart';
import 'package:myapp/core/services/http_error_handler.dart';
import 'package:myapp/core/utils/time_difference_handle.dart';
import 'package:myapp/features/home/presentation/project_info/project_info.dart';


class ProjectsView extends StatefulWidget {
  const ProjectsView({super.key});

  @override
  State<ProjectsView> createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State<ProjectsView> {
  final List<Project> projectsList = [];
  bool isLoading = true;

  // Scroll controller to manage scrolling behavior
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    fetchProjects();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(
            child: CircularProgressIndicator(color: Colors.blue),
          )
        : NotificationListener<ScrollNotification>(
            // Optimize scroll performance by reducing rebuild notifications
            onNotification: (ScrollNotification scrollInfo) {
              return true; // Prevents notification bubbling
            },
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.vertical,
              itemCount: projectsList.length,
              // Use builder instead of primary for better control
              primary: false,
              // Increase viewport cache to reduce rebuilding
              cacheExtent: 3000,
              // Add physics for smoother scrolling
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              // Add padding for better visual appearance
              padding: const EdgeInsets.symmetric(vertical: 1),
              itemBuilder: (context, index) {
                return RepaintBoundary(
                  child: ProjectCard(
                    key: Key(index.toString()), // Assuming Project has an id
                    project: projectsList[index],
                  ),
                );
              },
            ),
          );
  }

  Future<void> fetchProjects() async {
    try {
      final response = await ApiService.fetchRequest('/post');

      if (!mounted) return;

      httpErrorHandle(
        res: response,
        context: context,
        onSuccess: () {
          final List<dynamic> data = jsonDecode(response.body);
          setState(() {
            projectsList.clear();
            projectsList.addAll(
              data.map((json) => Project.fromJson(json)).toList(),
            );
            isLoading = false;
          });
          print('Total Projects: ${projectsList.length}');
        },
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
      });
      // Handle error appropriately
    }
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});
  final Project project;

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
                  child: CircleAvatar(
                    backgroundImage: project.user?.avatar != null
                        ? NetworkImage(project
                            .user!.avatar!) // Network image for user's avatar
                        : AssetImage('assets/Ellipse 307.png')
                            as ImageProvider, // Default local image
                    radius: 23,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${project.user?.firstName ?? 'user name'} ${project.user?.lastName ?? ''}', // User's name
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      '${project.user?.role} • ${getTimeDifference(project.createdAt)}', // User's status and time posted
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(), // Spacer to push buttons to the right
                IconButton(
                  icon: Row(
                    mainAxisSize: MainAxisSize
                        .min, // Ensures that the row occupies minimum space
                    children: [
                      Icon(Icons.person_add_alt_outlined,
                          color: Colors.blue, size: 19),
                      SizedBox(
                          width:
                              2), // 1 character space between the icon and text
                      Text(
                        "Connect", // Connect button text
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color:
                              Color.fromARGB(255, 0, 132, 255).withOpacity(1.0),
                        ),
                      ),
                    ],
                  ),
                  onPressed: () {
                    // Handle Connect action
                  },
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
                  child: Text(
                    project.title ?? "title", // Project title
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                RichText(
                  text: TextSpan(
                    text: project.description,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    children: [
                      TextSpan(
                        text: '...see more',
                        style: TextStyle(
                            color:
                                Color.fromARGB(255, 0, 0, 0).withOpacity(0.8)),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(builder: (context) => SamplePage()),
                            // );
                          },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6.0, // Space between keyword chips
                      children: project.projectTags
                              ?.map((tag) =>
                                  _buildKeywordChip(tag.name ?? "No tags"))
                              .toList() ??
                          [_buildKeywordChip("No tags available")],
                    )
                  ],
                ),
                const SizedBox(height: 16),
                // Project image
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                        8.0), // Rounded corners for the image
                    child: SizedBox(
                        width: MediaQuery.of(context).size.width * 0.9,
                        child: Image.asset(
                          'assets/Rectangle 40427.png',
                          fit: BoxFit.cover,
                        )), // Project image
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
                            backgroundColor: const Color.fromRGBO(
                                16, 112, 255, 1), // Button background color
                          ),
                          child: Center(
                            child: Container(
                              width: 110, // Fixed width for button
                              padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                              child: Center(
                                child: Row(
                                  children: [
                                    Image.asset(
                                        'assets/toProject.png'), // Join team icon
                                    const SizedBox(width: 8),
                                    const Text(
                                        'Join team'), // Join team button text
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
}
