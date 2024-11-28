import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/search_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SearchField(),
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 50,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar

            SizedBox(height: 10),

            // Search keyword section
            Text('Search keyword',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: [
                'IOS developer',
                'Backend engineer',
                'Designer',
                'Legal head',
                'Marketer',
              ].map((keyword) {
                return BuildKeywordChip(
                  keyword: keyword,
                );
              }).toList(),
            ),

            SizedBox(height: 10),

            // Recent section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                TextButton(
                    onPressed: () {},
                    child: Text(
                      'See all',
                      style: TextStyle(color: AppColors.appButtonColors),
                    )),
              ],
            ),
            Expanded(
              child: ListView.separated(
                itemCount: 3,
                separatorBuilder: (context, index) => Divider(
                  color: Colors.grey.shade300,
                  thickness: 1,
                ),
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(
                          'assets/splash_image.png'), // Replace with your image
                    ),
                    title: Text('Shivam K'),
                    subtitle:
                        Text(['Student', 'Entrepreneur', 'Mentor'][index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
