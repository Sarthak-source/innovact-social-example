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
import 'package:socket_io_client/socket_io_client.dart' as io;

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
    final socket = useState<io.Socket?>(null); // useState for socket
    final scrollController = useScrollController(); // useScrollController hook
    final messageCubit = context.read<MessageCubit>();
    final profileState = context.watch<ProfileCubit>().state;
    final userId = profileState.profileData?['id'];

    

    // Initialize socket connection inside useEffect
    useEffect(() {
      messageCubit.fetchPrivateMessages(connectionId);

      messageCubit.initializeSocket(socket);

      return () {
        socket.value
            ?.dispose(); // Dispose the socket connection on widget unmount
      };
    }, [connectionId]); // empty dependency array ensures this effect runs only once

    if (userId == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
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
            const SizedBox(width: 10),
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
                  return const Center(child: CircularProgressIndicator());
                } else if (state.error != null) {
                  return Center(child: Text('Error: ${state.error}'));
                }

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (scrollController.hasClients &&
                      state.messages.isNotEmpty) {
                    scrollController.animateTo(
                      scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                });

                return ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(10),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[index];
                    return MessageBubble(
                      text: message.message,
                      time: message.createdAt.timeAgo(),
                      isMe: userId == message.sender?.id,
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
                  id: DateTime.now().millisecondsSinceEpoch,
                  sender: Sender(
                    id: userId,
                    firstName: profileState.profileData?['firstName'] ?? '',
                    lastName: profileState.profileData?['lastName'] ?? '',
                    role: 'User',
                    avatar: profileState.profileData?['avatar'] ?? '',
                  ),
                  receiver: Receiver(
                    id: connectionId,
                    firstName: receiverName.split(' ').first,
                    lastName: receiverName.split(' ').last,
                    role: 'Receiver',
                    avatar: receiverImage,
                  ),
                  message: text.trim(),
                  createdAt: DateTime.now(),
                  isSeen: false,
                );

                if (socket.value?.connected ?? false) {
                  socket.value!.emit('private_message', {
                    'recieverId': message.receiver!.id,
                    'message': message.message,
                  });
                  messageCubit.sendMessage(message);
                  log("Message sent: ${message.message}");
                } else {
                  log("Socket is not connected.");
                }
              }
            },
          ),
        ],
      ),
    );
  }
}
