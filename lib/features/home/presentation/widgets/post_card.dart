import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/join_team_button.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/screens/base_info_screen.dart';
import 'package:inovact/features/home/presentation/widgets/post_card_shimmer_loader.dart';

class PostCard extends HookWidget {
  final BaseProject? project;
  final bool showImage;
  final void Function()? onLike;
  final void Function()? onConnect;

  final PostType? type;

  const PostCard(
      {super.key,
      this.project,
      this.showImage = false,
      this.onLike,
      this.type,
      this.onConnect});

  @override
  Widget build(BuildContext context) {
    if (project == null) {
      return PostCardShimmer();
    }

    final String? imageUrl = project!.projectDocuments?.isNotEmpty == true
        ? project!.projectDocuments!.first['url'] as String?
        : null;

    // Track if the project is liked and the like count
    final isLiked = useState(project!.hasLiked);
    final likesCount = useState(project!.projectLikes);

    void handleLikeTap() {
      // Check if already liked, if not, increment likes count
      if (!isLiked.value) {
        isLiked.value = true; // Set the like state to true
        likesCount.value = likesCount.value + 1; // Increment the like count
        if (onLike != null) {
          onLike!();
        }
      }
    }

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
                InkWell(
                  onTap: onConnect,
                  child: Row(
                    children: [
                      SvgIconWidget(
                        assetName: project!.connectionStatus == 'not connected'
                            ? 'assets/connect.svg'
                            : 'assets/connected.svg',
                        color: AppColors.appButtonColors,
                        size: 16,
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        project!.connectionStatus == 'not connected'
                            ? "Connect"
                            : 'Requested', // Connect button text
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: project!.connectionStatus == 'not connected'
                              ? AppColors.appButtonColors
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Project details
            InkWell(
              onTap: () {
                context.read<HomeCubit>().currentBaseProject(null);
                if (project != null) {
                  context.read<HomeCubit>().currentBaseProject(project);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProjectInfo(
                              onLike: onLike,
                              showImage: showImage,
                              project: project,
                              type: type,
                            )),
                  );
                } else {
                  showSnackbar('Something went wrong', context);
                }
              },
              child: project!.title != null
                  ? Text(
                      project!.title!,
                      style: const TextStyle(
                          fontSize: 16.0, fontWeight: FontWeight.w500),
                    )
                  : SizedBox.shrink(),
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
            if (project!.projectTags != null)
              if (project!.projectTags!.isNotEmpty) ...[
                const Text(
                  'Keywords',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6.0,
                  children: project!.projectTags!
                      .map((tag) => BuildKeywordChip(keyword: tag))
                      .toList(),
                ),
              ],

            const SizedBox(height: 16),

            // Display image if available and showImage is true
            if (showImage && imageUrl != null)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    imageUrl, // Default image if null
                    fit: BoxFit.cover,
                    width: context.width,
                    loadingBuilder: (BuildContext context, Widget child,
                        ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) {
                        return child; // When the image has loaded, display it
                      } else {
                        return Center(
                          // Display a loading spinner while the image is loading
                          child: SizedBox(
                            height: 200,
                            width: context.width,
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      (loadingProgress.expectedTotalBytes ?? 1)
                                  : null,
                            ),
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

            if (showImage) const SizedBox(height: 16),
            Row(
              children: [
                SvgIconWidget(
                  assetName: isLiked.value
                      ? 'assets/liked.svg'
                      : 'assets/likes_outlined.svg',
                  size: 24.0,
                  onTap: isLiked.value ? null : handleLikeTap,
                  color: Colors.black,
                ),
                const SizedBox(width: 5),
                Text('${likesCount.value}'), // Use the likesCount state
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
                project!.title != null ? JoinTeamButton() : SizedBox.shrink(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
