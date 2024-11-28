import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';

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
        itemCount: 5,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(
                  'assets/splash_image.png'), // Replace with your image
            ),
            title: Text('Shivam K'),
            subtitle: Text('Last seen yesterday', style: TextStyle(color: Color(0xFFADB5BD),fontSize: 12),),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                    backgroundColor: AppColors.appButtonColors,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: Text('Message'),
                ),
                SizedBox(width: 8),
                IconButton(
                  icon: SvgIconWidget(assetName: 'assets/close.svg', size: 30),
                  onPressed: () {},
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
