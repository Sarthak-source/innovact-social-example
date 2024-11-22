import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/core/constants/app_colors.dart';
import 'package:myapp/features/messages/presentation/widgets/message_bubble.dart';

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
          Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10.0, bottom: 25),
            child: Row(
              children: [
                IconButton(icon: Icon(Icons.add), onPressed: () {}),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText:
                          "Type message here", // The placeholder shown in the screenshot
                      hintStyle: TextStyle(
                        color: Colors.grey, // Match the text color
                        fontSize: 16, // Adjust to match the font size
                      ),
                      filled: true, // Ensures the background is filled
                      fillColor:
                          Color(0xFFF7F7FC), // Match the background color
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                            15), // Match the rounded corners
                        borderSide:
                            BorderSide.none, // No border as seen in the design
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 15,
                      ), // Padding to space the text properly
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: AppColors.appButtonColors),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
