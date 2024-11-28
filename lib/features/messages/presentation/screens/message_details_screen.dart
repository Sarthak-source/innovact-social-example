import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/chat_text_field.dart';
import 'package:inovact/core/common_widgets/message_bubble.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';

class MessageDetailScreen extends StatelessWidget {
  const MessageDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 30,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(
                  'assets/confirmation_image.png'), // Replace with actual image URL
            ),
            SizedBox(width: 10),
            Text('Shivam K'),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(10),
              children: [
                MessageBubble(
                  text: "Look what I built this week",
                  time: "16:46",
                  isMe: false,
                ),
                MessageBubble(
                  text: "Can I come over?",
                  time: "16:50",
                  isMe: true,
                ),
                MessageBubble(
                  text: "Of course, let me know if you're on your way",
                  time: "16:46",
                  isMe: false,
                ),
                MessageBubble(
                  text: "K, I'm on my way",
                  time: "16:50",
                  isMe: true,
                  status: "Read",
                ),
              ],
            ),
          ),
          ChatTextFiled(),
        ],
      ),
    );
  }
}


