import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/chat_text_field.dart';
import 'package:inovact/core/common_widgets/message_bubble.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/extensions/date_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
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
    // Use useContext to access the MessageCubit
    final messageCubit = context.read<MessageCubit>(); // Access MessageCubit
    final profileState =
        context.read<ProfileCubit>().state; // Access ProfileCubit state
    final userId = profileState.profileData?['id'];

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

                return ListView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[index];
                    return MessageBubble(
                      text: message.message,
                      time: message.createdAt.timeAgo(),
                      isMe: userId == message.sender.id,
                      status: message.isSeen ? 'seen' : 'not seen',
                    );
                  },
                );
              },
            ),
          ),
          ChatTextFiled(),
        ],
      ),
    );
  }
}



// class MessageDetailScreen extends StatelessWidget {
//   final String receiverName;
//   final String receiverImage;
//   final int connectionId;

//   const MessageDetailScreen({
//     super.key,
//     required this.receiverName,
//     required this.receiverImage,
//     required this.connectionId,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final messageCubit = context.read<MessageCubit>();

//     // Fetch private messages when the screen is initialized
   
//     return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
//        messageCubit.fetchPrivateMessages(connectionId);

//       int userId= state.profileData!['id'];
//       return Scaffold(
//         appBar: AppBar(
//           leading: IconButton(
//             icon: SvgIconWidget(
//               assetName: 'assets/back_icon.svg',
//               size: 30,
//             ),
//             onPressed: () => Navigator.pop(context),
//           ),
//           title: Row(
//             children: [
//               CircleAvatar(
//                 backgroundImage: NetworkImage(receiverImage),
//               ),
//               SizedBox(width: 10),
//               Text(receiverName),
//             ],
//           ),
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.black,
//           elevation: 0,
//         ),
//         body: Column(
//           children: [
//             Expanded(
//               child: BlocBuilder<MessageCubit, MessageState>(
//                 builder: (context, state) {
//                   if (state.isLoading) {
//                     return Center(child: CircularProgressIndicator());
//                   } else if (state.error != null) {
//                     return Center(child: Text('Error: ${state.error}'));
//                   }

//                   return ListView.builder(
//                     padding: EdgeInsets.all(10),
//                     itemCount: state.messages.length,
//                     itemBuilder: (context, index) {
//                       final message = state.messages[index];
//                       return MessageBubble(
//                         text: message.message,
//                         time: message.createdAt
//                             .timeAgo(), // Adjust based on your entity
//                         isMe:userId== message.sender.id, // Replace with your logic
//                         status: message.isSeen?'seen':'not seen', // Optional: Read/Delivered
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//             ChatTextFiled(
//                 // onSend: (text) {
//                 //   if (text.trim().isNotEmpty) {
//                 //     final message = Message(
//                 //       receiverId: connectionId,
//                 //       message: text,
//                 //       timestamp: DateTime.now().toIso8601String(),
//                 //       isSentByMe: true,
//                 //     );

//                 //     messageCubit.sendMessage(message);
//                 //   }
//                 // },
//                 ),
//           ],
//         ),
//       );
//     });
//   }
// }
