// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'comment_child_widget.dart';
import 'root_comment_widget.dart';
import 'tree_theme_data.dart';

typedef AvatarWidgetBuilder<T> = PreferredSize Function(
  BuildContext context,
  T value,
);
typedef ContentBuilder<T> = Widget Function(BuildContext context, T value);

class CommentTreeWidget<R, C> extends StatefulWidget {
  static const ROUTE_NAME = 'CommentTreeWidget';

  final R root;
  final List<C> replies;

  final AvatarWidgetBuilder<R>? avatarRoot;
  final ContentBuilder<R>? contentRoot;

  final AvatarWidgetBuilder<C>? avatarChild;
  final ContentBuilder<C>? contentChild;
  final TreeThemeData treeThemeData;
  final bool replyMode;

  const CommentTreeWidget(
    this.root,
    this.replies, {
    super.key,
    required this.treeThemeData,
    this.avatarRoot,
    this.contentRoot,
    this.avatarChild,
    this.contentChild,
    required this.replyMode,
  });

  @override
  CommentTreeWidgetState<R, C> createState() =>
      CommentTreeWidgetState<R, C>();
}

// class _CommentTreeWidgetState<R, C> extends State<CommentTreeWidget<R, C>> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<TreeThemeCubit>().updateTheme(widget.treeThemeData);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final PreferredSize avatarRoot = widget.avatarRoot!(context, widget.root);

//     return BlocBuilder<TreeThemeCubit, TreeThemeData>(
//       builder: (context, treeThemeData) {
//         return Column(
//           children: [
//            widget.replyMode? RootCommentWidget(
//               avatarRoot,
//               widget.contentRoot!(context, widget.root),
//             ):SizedBox.shrink(),
//             ...widget.replies.map(
//               (e) => CommentChildWidget(
//                 isLast:
//                     widget.replies.indexOf(e) == (widget.replies.length - 1),
//                 avatar: widget.avatarChild!(context, e),
//                 avatarRoot: avatarRoot.preferredSize,
//                 content: widget.contentChild!(context, e),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

class CommentTreeWidgetState<R, C> extends State<CommentTreeWidget<R, C>> {
  @override
  void initState() {
    super.initState();
    context.read<TreeThemeCubit>().updateTheme(widget.treeThemeData);
  }

  @override
  Widget build(BuildContext context) {
    final PreferredSize? avatarRoot = widget.avatarRoot != null
        ? widget.avatarRoot!(context, widget.root)
        : null;

    return BlocBuilder<TreeThemeCubit, TreeThemeData>(
      builder: (context, treeThemeData) {
        return Column(
          children: [
            if (widget.replyMode) ...[
              if (widget.contentRoot != null && avatarRoot != null)
                RootCommentWidget(
                  avatarRoot,
                  widget.contentRoot!(context, widget.root),
                ),
              // Show only CommentChildWidget for replies
              ...widget.replies.map((e) {
                final childAvatar = widget.avatarChild?.call(context, e);
                final childContent = widget.contentChild?.call(context, e);
                return (childAvatar != null && childContent != null)
                    ? CommentChildWidget(
                        isLast: widget.replies.indexOf(e) ==
                            (widget.replies.length - 1),
                        avatar: childAvatar,
                        avatarRoot: avatarRoot?.preferredSize ?? Size.zero,
                        content: childContent,
                      )
                    : SizedBox.shrink(); // Fallback for null childAvatar or childContent
              }),
            ] else ...[
              if (widget.contentRoot != null && avatarRoot != null)
                // RootCommentWidget(
                //   avatarRoot,
                //   widget.contentRoot!(context, widget.root),
                // ),
              // Wrap replies in RootCommentWidget
              ...widget.replies.map((e) {
                final childContent = widget.contentChild?.call(context, e);
                return childContent != null
                    ? RootCommentWidget(
                        avatarRoot,
                        childContent,
                      )
                    : SizedBox.shrink(); // Fallback for null childContent
              }),
            ],
          ],
        );
      },
    );
  }
}
