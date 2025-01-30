import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:share_plus/share_plus.dart';

class ShareButton extends StatelessWidget {
  final String link;
  final String description;

  const ShareButton({super.key, required this.link, required this.description});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return IconButton(
        onPressed: () async {
          final RenderBox box = context.findRenderObject() as RenderBox;

          // Share only text with the correct position and size of the button
          await Share.share(
            '$description $link',
            sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
          );
        },
        icon: SvgIconWidget(
          assetName: 'assets/share.svg',
          size: 24.0,
        ),
      );
    });
  }
}
