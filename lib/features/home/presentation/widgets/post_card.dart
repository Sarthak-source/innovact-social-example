import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/join_team_button.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/core/constants/app_colors.dart';
import 'package:myapp/core/extensions/responsive_ext.dart';
import 'package:myapp/features/home/presentation/widgets/key_word_chip.dart';
import 'package:myapp/features/home/presentation/widgets/project_info.dart';

class PostCard extends StatelessWidget {
  final bool showImage;
  const PostCard({super.key, this.showImage=false});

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
                        AssetImage('assets/splash_image.png'), // User avatar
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
                        fontWeight: FontWeight.w500,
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
                SvgIconWidget(
                  assetName: 'assets/connect.svg',
                  color: AppColors.appButtonColors,
                  size: 16,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  "Connect", // Connect button text
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.appButtonColors,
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
                    style:
                        TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w300),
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
                showImage
                    ? Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(
                              8.0), // Rounded corners for the image
                          child: Image.asset(
                            'assets/rectangle_home.png',
                            fit: BoxFit.cover,
                            width: context.width,
                          ), // Project image
                        ),
                      )
                    : SizedBox.shrink(),
                const SizedBox(height: 16),
                Row(
                  children: [
                    SvgIconWidget(
                      assetName:
                          'assets/likes_outlined.svg', // Like icon (SVG version)
                      size: 24.0, // Adjust the size as needed
                      color: Colors.black,
                    ),
                    const SizedBox(width: 5),
                    const Text('15'), // Like count
                    const SizedBox(width: 9),
                    SvgIconWidget(
                      assetName:
                          'assets/chat_round.svg', // Comment icon (SVG version)
                      size: 24.0,
                    ),
                    const SizedBox(width: 5),
                    const Text('8'), // Comment count
                    const SizedBox(width: 8),
                    SvgIconWidget(
                      assetName: 'assets/share.svg', // Share icon (SVG version)
                      size: 24.0,
                    ),
                    const Spacer(),
                    JoinTeamButton()
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
