import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';

class RequestsTab extends StatelessWidget {
  const RequestsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = ['Student', 'Entrepreneur', 'Mentor'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView.separated(
        separatorBuilder: (context, index) => Divider(
            color: Colors.grey.shade300,
            thickness: 1,
          ),
        itemCount: roles.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/splash_image.png'), // Replace with your image
            ),
            title: Text('Shivam K'),
            subtitle: Text(roles[index]),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon:  SvgIconWidget(assetName: 'assets/close.svg', size: 30),
                  onPressed: () {},
                ),
                IconButton(
                  icon:  SvgIconWidget(assetName: 'assets/select.svg', size: 40,color: AppColors.appButtonColors,),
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
