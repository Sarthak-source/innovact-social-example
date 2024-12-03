import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/join_team_button.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/home/domain/entities/project.dart';
import 'package:inovact/features/home/presentation/widgets/post_card_shimmer_loader.dart';
import 'package:inovact/features/home/presentation/widgets/project_info.dart';

class PostCard extends StatelessWidget {
  final Project? project;
  final bool showImage;

  const PostCard({
    super.key,
    this.project,
    this.showImage = false,
  });

  @override
  Widget build(BuildContext context) {
    if (project == null) {
      return PostCardShimmer();
    }

    final String? imageUrl = project!.projectDocuments?.isNotEmpty == true
        ? project!.projectDocuments!.first['url'] as String?
        : null;

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with user information
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(project!.user!['avatar']),
                  radius: 23,
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${project!.user!['first_name']} ${project!.user!['last_name']}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                    const Text(
                      'Entrepreneur', // This can be dynamically fetched if needed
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

            // Project details
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ProjectInfo(), // Add appropriate arguments
                  ),
                );
              },
              child: Text(
                project!.title,
                style: const TextStyle(
                    fontSize: 16.0, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              project!.description ?? 'No description provided.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 8),

            // Keywords section
            if (project!.projectTags.isNotEmpty) ...[
              const Text(
                'Keywords',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6.0,
                children: project!.projectTags
                    .map((tag) => BuildKeywordChip(keyword: tag))
                    .toList(),
              ),
            ],

            const SizedBox(height: 16),

            // Display image if available and showImage is true
            if (showImage)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    imageUrl ??
                        'assets/place_holder_image.png', // Default image if null
                    fit: BoxFit.cover,
                    width: context.width,
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child; // When the image has loaded, display it
                      } else {
                        return Center(
                          // Display a loading spinner while the image is loading
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    (loadingProgress.expectedTotalBytes ?? 1)
                                : null,
                          ),
                        );
                      }
                    },
                    errorBuilder: (BuildContext context, Object error,
                        StackTrace? stackTrace) {
                      return Image.asset('assets/place_holder_image.png',
                          fit: BoxFit.cover,
                          width: context
                              .width); // Error image if the loading fails
                    },
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // Like, comment, and share section
            Row(
              children: [
                SvgIconWidget(
                  assetName: 'assets/likes_outlined.svg',
                  size: 24.0,
                  color: Colors.black,
                ),
                const SizedBox(width: 5),
                Text('${project!.projectLikes}'),
                const SizedBox(width: 9),
                SvgIconWidget(
                  assetName: 'assets/chat_round.svg',
                  size: 24.0,
                ),
                const SizedBox(width: 5),
                Text('${project!.projectComments?.length ?? 0}'),
                const SizedBox(width: 8),
                SvgIconWidget(
                  assetName: 'assets/share.svg',
                  size: 24.0,
                ),
                const Spacer(),
                JoinTeamButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
