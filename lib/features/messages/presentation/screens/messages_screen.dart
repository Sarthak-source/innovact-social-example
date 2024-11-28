import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/core/constants/app_colors.dart';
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
        child: ListView.separated(
          separatorBuilder: (context, index) => Divider(
            color: Colors.grey.shade300,
            thickness: 1,
          ),
          itemCount: 5,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage('assets/confirmation_image.png'),
                radius: 25,
              ),
              title: Text(
                'Athalia Putri',
                style: TextStyle(fontSize: 14),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  index == 0 ? "Thanks man" : "Have you seen the file?",
                  style: TextStyle(
                      color: index % 2 == 0
                          ? Color(0xFF0F1828)
                          : Color(0xFFADB5BD),
                      fontSize: 12),
                ),
              ), // Dynamic text for demo
              trailing: index % 2 == 0
                  ? Icon(Icons.circle,
                      color: AppColors.appButtonColors, size: 14)
                  : null, // Show unread indicator
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MessageDetailScreen()),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
