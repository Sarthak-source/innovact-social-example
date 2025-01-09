import 'package:flutter/material.dart';
import 'package:inovact/core/constants/app_colors.dart';

class ChatTextFiled extends StatefulWidget {
  final void Function(String text)? onSend;

  const ChatTextFiled({
    this.onSend,
    super.key,
  });

  @override
  _ChatTextFiledState createState() => _ChatTextFiledState();
}

class _ChatTextFiledState extends State<ChatTextFiled> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, right: 10.0, bottom: 25),
      child: Row(
        children: [
          IconButton(icon: Icon(Icons.add), onPressed: () {}),
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Type message here", // The placeholder shown in the screenshot
                hintStyle: TextStyle(
                  color: Colors.grey, // Match the text color
                  fontSize: 16, // Adjust to match the font size
                ),
                filled: true, // Ensures the background is filled
                fillColor: Color(0xFFF7F7FC), // Match the background color
                border: OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(15), // Match the rounded corners
                  borderSide: BorderSide.none, // No border as seen in the design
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
            onPressed: () {
              if (widget.onSend != null) {
                widget.onSend!(_controller.text);
                _controller.clear(); // Clear the text field after sending
              }
            },
          ),
        ],
      ),
    );
  }
}
