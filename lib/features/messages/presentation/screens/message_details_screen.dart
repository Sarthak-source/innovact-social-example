import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/chat_text_field.dart';
import 'package:inovact/core/common_widgets/message_bubble.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/features/messages/presentation/controllers/message_cubit.dart';
import 'package:inovact/features/messages/presentation/controllers/message_state.dart';

class MessageDetailScreen extends StatelessWidget {
  final String receiverName;
  final String receiverImage;

  const MessageDetailScreen({
    super.key,
    required this.receiverName,
    required this.receiverImage,
  });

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
              backgroundImage: NetworkImage(receiverImage), // Replace with actual image URL
            ),
            SizedBox(width: 10),
            Text(receiverName),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<MessageCubit, MessageState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state.error != null) {
                  return Center(child: Text('Error: ${state.error}'));
                }

                return ListView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[index];
                    return MessageBubble(
                      text: message.message,
                      time: message.message, // Adjust based on your entity
                      isMe: false, // Replace with your logic
                      status: message.message, // Optional: Read/Delivered
                    );
                  },
                );
              },
            ),
          ),
          ChatTextFiled(
            // onSend: (text) {
            //   if (text.trim().isNotEmpty) {
            //     final cubit = context.read<MessageCubit>();
            //     cubit.sendMessage(Message(
            //       receiverId: 123, // Replace with actual receiver ID
            //       message: text,
            //       timestamp: DateTime.now().toIso8601String(), // Add timestamp
            //       isSentByMe: true,
            //     ));
            //   }
            // },
          ),
        ],
      ),
    );
  }
}
