import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/chat_text_field.dart';
import 'package:inovact/core/common_widgets/message_bubble.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
    );
  }
}
