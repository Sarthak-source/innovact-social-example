import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/home/presentation/widgets/comments/data/comment.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/comment_tree_widget.dart';
import 'package:inovact/features/home/presentation/widgets/comments/widgets/tree_theme_data.dart';

class ProjectInfo extends StatelessWidget {
  const ProjectInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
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
      body: Column(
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
                              child: const CircleAvatar(
                                backgroundImage:
                                    AssetImage('assets/Ellipse 307.png'),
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
                              icon: SvgIconWidget(
                                assetName: 'assets/connect.svg',
                                color: AppColors.appButtonColors,
                                size: 16,
                              ),
                              onPressed: () {},
                            ),
                            Text(
                              "Connect",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 0, 132, 255)
                                    .withOpacity(1.0),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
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
                                  color:
                                      const Color.fromARGB(255, 255, 255, 255)
                                          .withOpacity(1.0),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            InkWell(
                              onTap: () {},
                              child: const Text(
                                'Building pin-less UPI transaction app',
                                style: TextStyle(fontSize: 16.0),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure',
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[600]),
                            ),
                            Text(
                              'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore ',
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[600]),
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
                                        .withOpacity(1.0),
                                  ),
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
                            Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.asset(
                                  'assets/rectangle_home.png',
                                  fit: BoxFit.cover,
                                  width: context.width,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                SvgIconWidget(
                                  assetName: 'assets/likes_outlined.svg',
                                  size: 24.0,
                                  color: Colors.black,
                                ),
                                const SizedBox(width: 5),
                                const Text('15'),
                                const SizedBox(width: 9),
                                SvgIconWidget(
                                  assetName: 'assets/chat_round.svg',
                                  size: 24.0,
                                ),
                                const SizedBox(width: 5),
                                const Text('8'),
                                const SizedBox(width: 8),
                                SvgIconWidget(
                                  assetName: 'assets/share.svg',
                                  size: 24.0,
                                ),
                                const Spacer(),
                                Row(
                                  children: [
                                    TextButton(
                                      onPressed: () {},
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.white,
                                        backgroundColor: const Color.fromRGBO(
                                            121, 124, 123, 1),
                                      ),
                                      child: const Row(
                                        children: [
                                          Icon(Icons.access_time),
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
                // Comments Section

                _buildCommentSection(),
                //_buildCommentSection(),
              ],
            ),
          ),
          // Add Comment Section
          Padding(
            padding: const EdgeInsets.only(right: 15, left: 15, bottom: 24),
            child: Row(
              children: [
                Expanded(
                    child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200], // Light grey background
                    borderRadius: BorderRadius.circular(8), // Rounded corners
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Leave a comment",
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 20),
                    ),
                  ),
                )),
                const SizedBox(width: 8),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    // Handle comment send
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
      ),
    );
  }

  Widget _buildKeywordChip(String keyword) {
    return BuildKeywordChip(keyword: keyword);
  }

  Widget _buildCommentSection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: CommentTreeWidget<Comment, Comment>(
              Comment(
                  avatar: 'null',
                  userName: 'null',
                  content: 'felangel made felangel/cubit_and_beyond public '),
              [
                Comment(
                    avatar: 'null',
                    userName: 'null',
                    content: 'A Dart template generator which helps teams'),
                Comment(
                    avatar: 'null',
                    userName: 'null',
                    content:
                        'A Dart template generator which helps teams generator which helps teams generator which helps teams'),
                Comment(
                    avatar: 'null',
                    userName: 'null',
                    content: 'A Dart template generator which helps teams'),
                Comment(
                    avatar: 'null',
                    userName: 'null',
                    content:
                        'A Dart template generator which helps teams generator which helps teams '),
              ],
              treeThemeData:
                  TreeThemeData(lineColor: Colors.grey, lineWidth: 1),
              avatarRoot: (context, data) => PreferredSize(
                preferredSize: Size.fromRadius(18),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey,
                  backgroundImage: AssetImage('assets/avatar_2.png'),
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
              contentChild: (context, data) {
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
                            'dangngocduc',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                          ),
                          SizedBox(
                            height: 4,
                          ),
                          Text(
                            '${data.content}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w300,
                                    color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                    DefaultTextStyle(
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Colors.grey[700], fontWeight: FontWeight.bold),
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
              },
              contentRoot: (context, data) {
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
                            'dangngocduc',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                          ),
                          SizedBox(
                            height: 4,
                          ),
                          Text(
                            '${data.content}',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(
                                    fontWeight: FontWeight.w300,
                                    color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                    DefaultTextStyle(
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          color: Colors.grey[700], fontWeight: FontWeight.bold),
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
              },
            ),
          ),
        ],
      ),
    );
  }
}
