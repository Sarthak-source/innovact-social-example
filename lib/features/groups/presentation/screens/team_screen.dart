import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/features/groups/presentation/widgets/team_card.dart';

import 'team_details_screen.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SearchAppBar(context: context),
      body: ListView(
        padding: EdgeInsets.all(16.0),
        children: [
          TeamCard(
            imagePath:
                'assets/confirmation_image.png', // Replace with your asset
            title: 'DevPlatform by SOS team',
            status: 'Ideation',
            avatars: [
              'assets/confirmation_image.png',
              'assets/splash_image.png',
              'assets/confirmation_image.png'
            ],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => TeamDetailsScreen()),
              );
            },
          ),
          TeamCard(
              imagePath: 'assets/rectangle_home.png', // Replace with your asset
              title: 'Obstacle avoider bot',
              status: 'Almost complete',
              avatars: [
                'assets/splash_image.png',
                'assets/confirmation_image.png',
                'assets/confirmation_image.png'
              ],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TeamDetailsScreen()),
                );
              }),
          TeamCard(
              imagePath: 'assets/splash_image.png', // Replace with your asset
              title: 'Crypto project',
              status: 'Ideation',
              avatars: [
                'assets/confirmation_image.png',
                'assets/confirmation_image.png',
                'assets/confirmation_image.png'
              ],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TeamDetailsScreen()),
                );
              }),
        ],
      ),
    );
  }
}
