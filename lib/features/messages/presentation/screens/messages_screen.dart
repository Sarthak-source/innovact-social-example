import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/messages/presentation/controllers/message_cubit.dart';
import 'package:inovact/features/messages/presentation/controllers/message_state.dart';
import 'package:inovact/features/messages/presentation/screens/message_details_screen.dart';

class MessageListScreen extends StatelessWidget {
  const MessageListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SearchAppBar(
        context: context,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
        child: BlocBuilder<MessageCubit, MessageState>(
          builder: (context, state) {
            if (state.isLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state.error != null) {
              return Center(child: Text(state.error!));
            } else {
              return ListView.separated(
                separatorBuilder: (context, index) => Divider(
                  color: Colors.grey.shade300,
                  thickness: 1,
                ),
                itemCount: state.connections.length,
                itemBuilder: (context, index) {
                  final connection = state.connections[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(connection.user.avatar),
                      radius: 25,
                    ),
                    title: Text(
                      connection.user
                          .firstName, // Assuming user's first name is enough
                      style: TextStyle(fontSize: 14),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        connection.latestMessage?.toString() ?? 'No message',
                        style: TextStyle(
                          color: connection.latestMessage.toString()!='no new messages'
                              ? Color(0xFF0F1828)
                              : Color(0xFFADB5BD),
                          fontSize: 12,
                        ),
                      ),
                    ),
                    trailing: connection.numberOfUnreadMessages > 0
                        ? Icon(Icons.circle,
                            color: AppColors.appButtonColors, size: 14)
                        : null,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => MessageDetailScreen(
                                receiverName: connection.user.firstName,
                                receiverImage: connection.user.avatar,
                                connectionId: connection.user1)),
                      );
                    },
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
