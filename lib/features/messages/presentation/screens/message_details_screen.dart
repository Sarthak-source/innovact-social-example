import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/chat_text_field.dart';
import 'package:inovact/core/common_widgets/message_bubble.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/extensions/date_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/messages/domain/entities/message.dart';
import 'package:inovact/features/messages/presentation/controllers/message_cubit.dart';
import 'package:inovact/features/messages/presentation/controllers/message_state.dart';

class MessageDetailScreen extends HookWidget {
  final String receiverName;
  final String receiverImage;
  final int connectionId;

  const MessageDetailScreen({
    super.key,
    required this.receiverName,
    required this.receiverImage,
    required this.connectionId,
  });

  @override
  Widget build(BuildContext context) {
    // Create a ScrollController
    final scrollController = useMemoized(() => ScrollController());

    final messageCubit = context.read<MessageCubit>(); // Access MessageCubit
    final profileState =
        context.read<ProfileCubit>().state; // Access ProfileCubit state
    final userId = profileState.profileData?['id'];

    log("senddddd ${userId.toString()}");

    // Fetch private messages when the widget is first built
    useEffect(() {
      messageCubit.fetchPrivateMessages(connectionId);
      return null; // No cleanup function needed
    }, [connectionId]); // Depend on connectionId

    if (profileState.profileData == null) {
      return Center(child: CircularProgressIndicator());
    }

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
              backgroundImage: NetworkImage(receiverImage),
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

                // Only scroll to the bottom if a new message has been added
                if (state.messages.isNotEmpty) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    // Animate to the bottom of the list
                    scrollController.animateTo(
                      scrollController.position.maxScrollExtent,
                      duration: Duration(
                          milliseconds: 300), // Duration of the animation
                      curve: Curves
                          .easeInOut, // You can change the curve as per your preference
                    );
                  });
                }

                return ListView.builder(
                  controller: scrollController, // Attach the ScrollController
                  padding: EdgeInsets.all(10),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[index];
                    return MessageBubble(
                      text: message.message,
                      time: message.createdAt.timeAgo(),
                      isMe: userId == message.sender!.id,
                      status: message.isSeen ? 'seen' : 'not seen',
                    );
                  },
                );
              },
            ),
          ),
          ChatTextFiled(
            onSend: (text) {
              if (text.trim().isNotEmpty) {
                final message = Message(
                  id: DateTime.now()
                      .millisecondsSinceEpoch, // Unique message ID
                  sender: Sender(
                    id: userId, // Replace with current user's ID
                    firstName: 'John', // Replace with current user's first name
                    lastName: 'Doe', // Replace with current user's last name
                    role: 'User', // Replace with current user's role
                    avatar:
                        'avatar_url', // Replace with current user's avatar URL
                  ),
                  receiver: Receiver(
                    id: connectionId, // Replace with the receiver's ID
                    firstName:
                        'Receiver FirstName', // Replace with receiver's first name
                    lastName:
                        'Receiver LastName', // Replace with receiver's last name
                    role: 'Receiver Role', // Replace with receiver's role
                    avatar:
                        'receiver_avatar_url', // Replace with receiver's avatar URL
                  ),
                  message: text.trim(),
                  createdAt: DateTime.now(),
                  isSeen:
                      false, // Default to false; update based on read status
                );

                messageCubit.sendMessage(message);
              }
            },
          ),
        ],
      ),
    );
  }
}
