import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/search_field.dart';
import 'package:myapp/features/home/presentation/widgets/key_word_chip.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SearchField(),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: 20),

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

            SizedBox(height: 30),

            // Recent section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recent',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: Text('See all')),
              ],
            ),
            Expanded(
              child: ListView(
                children: List.generate(3, (index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(
                          'assets/smiley1.jpg'), // Replace with your image
                    ),
                    title: Text('Shivam K'),
                    subtitle:
                        Text(['Student', 'Entrepreneur', 'Mentor'][index]),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
