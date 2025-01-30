import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/join_team_button.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/share_button.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/functions/url_launcher.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:inovact/features/home/presentation/widgets/comments/data/comment.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/comment_tree_widget.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/tree_theme_data.dart';
import 'package:inovact/features/home/presentation/widgets/connection_button.dart';

class ProjectInfo extends HookWidget {
  final BaseProject? project;

  final bool showImage;
  final void Function()? onLike;
  final void Function()? onConnect;
  final void Function()? onDisconnect;

  final PostType? type;

  const ProjectInfo({
    super.key,
    this.project,
    this.showImage = false,
    this.onConnect,
    this.onDisconnect,
    this.onLike,
    this.type,
  });

  @override
  Widget build(BuildContext context) {
    final commentsController = useTextEditingController();

    final String? imageUrl = project!.projectDocuments?.isNotEmpty == true
        ? project!.projectDocuments!.first['url'] as String?
        : null;
    final isLiked = useState(project!.hasLiked);
    final likesCount = useState(project!.projectLikes);

    final commentsCount = useState(project!.projectComments?.length);

    void handleLikeTap() {
      // Check if already liked, if not, increment likes count
      if (!isLiked.value) {
        isLiked.value = true; // Set the like state to true
        likesCount.value = likesCount.value + 1; // Increment the like count
        if (onLike != null) {
          onLike!();
        }
      } else {
        isLiked.value = false; // Set the like state to true
        likesCount.value = likesCount.value - 1; // Increment the like count
        if (onLike != null) {
          onLike!();
        }
      }
    }

    void handleCommentsTap() {
      commentsCount.value =
          commentsCount.value! + 1; // Increment the like count
    }

    log(project!.projectComments.toString());

    final localComments =
        useState<List<dynamic>>(project!.projectComments ?? []);

    void addCommentToLocalList(String commentText) {
      final newComment = {
        'text': commentText,
        'user': {
          'avatar': project!.user!['avatar'],
          'first_name': project!.user!['first_name'],
          'last_name': project!.user!['last_name'],
        }
      };
      localComments.value = [...localComments.value, newComment];
    }

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state0) {
        if (state0.isLoading) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            leading: IconButton(
              padding: EdgeInsets.zero,
              icon: SvgIconWidget(
                assetName: 'assets/back_icon.svg',
                size: 30,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            actions: [
              Container(
                margin: EdgeInsets.only(right: 10),
                width: 38, // Ensures the container is a perfect circle
                height: 38, // Same as width
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(242, 242, 242, 1), // Grey color
                  shape: BoxShape.circle, // Makes it circular
                ),
                child: IconButton(
                  icon: const SvgIconWidget(
                    assetName: 'assets/notification.svg',
                    size: 18, // Size of the icon
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          body: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Card(
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(2),
                                    child: CircleAvatar(
                                      backgroundImage: NetworkImage(
                                          project!.user!['avatar']),
                                      radius: 23,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${project!.user!['first_name']} ${project!.user!['last_name']}',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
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
                                  ConnectionButton(
                                      project: project,
                                      onConnect: onConnect,
                                      onDisconnect: onDisconnect),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding:
                                        const EdgeInsets.fromLTRB(15, 4, 15, 4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color:
                                          const Color.fromRGBO(51, 168, 55, 1),
                                    ),
                                    child: Text(
                                      "${project!.status}",
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: const Color.fromARGB(
                                              255, 255, 255, 255)),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  project!.title != null
                                      ? Text(
                                          project!.title!,
                                          style: const TextStyle(
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.w500),
                                        )
                                      : SizedBox.shrink(),
                                  const SizedBox(height: 8),
                                  Text(
                                    project!.description ??
                                        'No description provided.',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Text(
                                      //   "Keywords",
                                      //   style: TextStyle(
                                      //     fontSize: 15,
                                      //     color: const Color.fromARGB(255, 0, 0, 0)
                                      //         .withOpacity(1.0),
                                      //   ),
                                      // ),
                                      // const SizedBox(height: 10),
                                      Wrap(
                                        spacing: 6.0,
                                        children: project!.projectTags!
                                            .map((tag) =>
                                                BuildKeywordChip(keyword: tag))
                                            .toList(),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  // Display image if available and showImage is true
                                  if (imageUrl != null)
                                    Center(
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        child: Image.network(
                                          imageUrl, // Default image if null
                                          fit: BoxFit.cover,
                                          width: context.width,
                                          loadingBuilder: (BuildContext context,
                                              Widget child,
                                              ImageChunkEvent?
                                                  loadingProgress) {
                                            if (loadingProgress == null) {
                                              return child; // When the image has loaded, display it
                                            } else {
                                              return Center(
                                                // Display a loading spinner while the image is loading
                                                child: SizedBox(
                                                  height: 200,
                                                  width: context.width,
                                                  child:
                                                      CircularProgressIndicator(
                                                    value: loadingProgress
                                                                .expectedTotalBytes !=
                                                            null
                                                        ? loadingProgress
                                                                .cumulativeBytesLoaded /
                                                            (loadingProgress
                                                                    .expectedTotalBytes ??
                                                                1)
                                                        : null,
                                                  ),
                                                ),
                                              );
                                            }
                                          },
                                          errorBuilder: (BuildContext context,
                                              Object error,
                                              StackTrace? stackTrace) {
                                            return Image.asset(
                                                'assets/place_holder_image.png',
                                                fit: BoxFit.cover,
                                                width: context
                                                    .width); // Error image if the loading fails
                                          },
                                        ),
                                      ),
                                    ),

                                  if (imageUrl != null)
                                    const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      SvgIconWidget(
                                        assetName: isLiked.value
                                            ? 'assets/liked.svg'
                                            : 'assets/likes_outlined.svg',
                                        size: 24.0,
                                        onTap: isLiked.value
                                            ? handleLikeTap
                                            : handleLikeTap,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 5),
                                      Text('${likesCount.value}'),
                                      const SizedBox(width: 9),
                                      SvgIconWidget(
                                        assetName: 'assets/chat_round.svg',
                                        size: 24.0,
                                      ),
                                      const SizedBox(width: 5),
                                      Text('${commentsCount.value}'),
                                      const SizedBox(width: 8),
                                      ShareButton(
                                        link: '',
                                        description: '',
                                      ),
                                      const SizedBox(width: 16),
                                      (type != PostType.thought) &&
                                              (project?.link != '' ||
                                                  project!.link!.isNotEmpty)
                                          ? SvgIconWidget(
                                              onTap: () {
                                                launchExternalUrl(
                                                    project!.link!);
                                              },
                                              assetName: 'assets/union.svg',
                                              size: 24.0,
                                            )
                                          : SizedBox.shrink(),
                                      //const Spacer(),
                                      const Spacer(),
                                      if (project?.team != null)
                                        JoinTeamButton(
                                          postedBy: project!.user?['role'],
                                          teamId: project!.team!.id,
                                          teamRequests:
                                              project!.team!.teamRequests,
                                          teamList: project!.team!.teamMembers,
                                          type: type,
                                        ),
                                      if (project?.team == null)
                                        SizedBox.shrink(), // Row(
                                      //   children: [
                                      //     TextButton(
                                      //       onPressed: () {},
                                      //       style: TextButton.styleFrom(
                                      //         foregroundColor: Colors.white,
                                      //         backgroundColor: const Color.fromRGBO(
                                      //             121, 124, 123, 1),
                                      //       ),
                                      //       child: const Row(
                                      //         children: [
                                      //           Icon(Icons.access_time),
                                      //           SizedBox(width: 8),
                                      //           Text('Requested'),
                                      //         ],
                                      //       ),
                                      //     ),
                                      //   ],
                                      // )
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Comments Section

                      _buildCommentSection(localComments.value),

                      //_buildCommentSection(),
                    ],
                  ),
                ),
                // Add Comment Section
                Padding(
                  padding:
                      const EdgeInsets.only(right: 15, left: 15, bottom: 24),
                  child: Row(
                    children: [
                      Expanded(
                          child: Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[200], // Light grey background
                          borderRadius:
                              BorderRadius.circular(8), // Rounded corners
                        ),
                        child: TextField(
                          controller: commentsController,
                          decoration: InputDecoration(
                            hintText: "Leave a comment",
                            border: InputBorder.none,
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 20),
                          ),
                        ),
                      )),
                      const SizedBox(width: 8),
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          context
                              .read<HomeCubit>()
                              .addComment(
                                  comment: commentsController.text,
                                  itemId: project!.id,
                                  type: type!,
                                  user: {
                                    "id": state.profileData!['id'],
                                    "avatar": state.profileData!['avatar'],
                                    "first_name":
                                        state.profileData!['first_name'],
                                    "last_name":
                                        state.profileData!['last_name'],
                                    "role": state.profileData!['role'],
                                  },
                                  context: context)
                              .then((success) {
                            if (success) {
                              addCommentToLocalList(commentsController.text);
                              commentsController.clear();
                              handleCommentsTap();
                            }
                          });
                        },
                        icon: Transform.scale(
                            scale: 1.4,
                            child: const SvgIconWidget(
                              assetName: 'assets/send_comment.svg',
                              filterColor: false,
                            )),
                        //color: Theme.of(context).primaryColor,
                      ),
                    ],
                  ),
                ),
              ],
            );
          }),
        );
      },
    );
  }

  Widget _buildCommentSection(List comments) {
    if (comments.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          'No comments yet.',
          style: TextStyle(color: Colors.grey[600], fontSize: 14),
        ),
      );
    }

    // Assuming projectComments is a List of Maps

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Comments',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: CommentTreeWidget<dynamic, dynamic>(
              replyMode: false,
              // Root comment placeholder
              Comment(
                avatar: project!.user?['avatar'] ?? '',
                userName:
                    '${project!.user?['first_name'] ?? 'Unknown'} ${project!.user?['last_name'] ?? ''}',
                content: 'Comments section',
              ),
              // Map project comments to the CommentTreeWidget's child list
              comments.map((comment) {
                final user = comment['user'];
                return Comment(
                  avatar: user?['avatar'] ?? 'assets/avatar_placeholder.png',
                  userName:
                      '${user?['first_name'] ?? 'Anonymous'} ${user?['last_name'] ?? ''}',
                  content: comment['text'],
                );
              }).toList(),
              treeThemeData: TreeThemeData(
                lineWidth: 1.5,
                lineColor: Colors.grey.shade300,
              ),
              avatarRoot: (context, data) => PreferredSize(
                preferredSize: Size.fromRadius(18),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey,
                  backgroundImage: AssetImage(data.avatar),
                ),
              ),
              avatarChild: (context, data) => PreferredSize(
                preferredSize: Size.fromRadius(12),
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.grey,
                  backgroundImage: AssetImage('assets/avatar_1.png'),
                ),
              ),
              contentChild: (context, data) => childStyle(context, data),
              contentRoot: (context, data) => rootStyle(context, data),
            ),
          ),
        ],
      ),
    );
  }

  Column childStyle(BuildContext context, Comment data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          decoration: BoxDecoration(
              //color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.userName!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600, color: Colors.black),
              ),
              SizedBox(
                height: 4,
              ),
              Text(
                '${data.content}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w300, color: Colors.black),
              ),
            ],
          ),
        ),
        DefaultTextStyle(
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(color: Colors.grey[700], fontWeight: FontWeight.bold),
          child: Padding(
            padding: EdgeInsets.only(top: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 8,
                ),
                SvgIconWidget(
                  assetName: 'assets/likes_outlined.svg',
                  size: 15.0,
                  color: Colors.black,
                ),
                SizedBox(
                  width: 14,
                ),
                Text(
                  'Reply',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Column rootStyle(BuildContext context, Comment data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          decoration: BoxDecoration(
              //color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.userName!,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(fontWeight: FontWeight.w600, color: Colors.black),
              ),
              SizedBox(
                height: 4,
              ),
              Text(
                '${data.content}',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(fontWeight: FontWeight.w300, color: Colors.black),
              ),
            ],
          ),
        ),
        DefaultTextStyle(
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(color: Colors.grey[700], fontWeight: FontWeight.bold),
          child: Padding(
            padding: EdgeInsets.only(top: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 8,
                ),
                SvgIconWidget(
                  assetName: 'assets/likes_outlined.svg',
                  size: 15.0,
                  color: Colors.black,
                ),
                SizedBox(
                  width: 14,
                ),
                Text('Reply'),
              ],
            ),
          ),
        )
      ],
    );
  }
}
