import 'package:flutter/material.dart';

class ConnectionsTab extends StatelessWidget {
  const ConnectionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView.separated(
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey.shade300,
          thickness: 1,
        ),
        itemCount: 4,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(
                  'assets/splash_image.png'), // Replace with your image
            ),
            title: Text('Shivam K'),
            subtitle: Text('Last seen yesterday', style: TextStyle(color: Color(0xFFADB5BD),fontSize: 12),),
            
          );
        },
      ),
    );
  }
}
