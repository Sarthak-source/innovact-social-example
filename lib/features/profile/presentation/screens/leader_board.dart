import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text(
          "Leaderboard",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: CoinWidget(
              iconPath: "assets/profile_coin.svg", // Your icon path
              label:
                  '${context.read<ProfileCubit>().state.profileData!['user_point']['points']}',
              //'${state.profileData!['user_point']['points']}', // The label text
              onPressed: () {
                // Define the action when the icon is pressed
                log("Icon pressed!");
              },
            ),
          ),
        ],
      ),
      body: EditContainer(
        child: Column(
          children: [
            // Top 3 Players
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // 2nd Place
                  _buildTopPlayer(
                      "Rajkumari Ra..", "4056", "assets/avatar2.png", 2),
                  // 1st Place
                  Column(
                    children: [
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Container(
                            width: 100, // Diameter = radius * 2 + border width
                            height: 108,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color:
                                    AppColors.appButtonColors, // Border color
                                width: 4.0, // Border width
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 50,
                              backgroundImage: AssetImage("assets/avatar1.png"),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            child: Icon(Icons.star,
                                color: Colors.yellow, size: 24),
                          ),

                           Positioned(
              top:88,
              right: 40,
              child: Container(
                width: 20, // Adjust width and height for the circle size
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.appButtonColors, // Background color
                  shape: BoxShape.circle, // Makes the container round
                ),
                alignment:
                    Alignment.center, // Centers the text inside the container
                child: Text(
                  '1', // Text to display
                  style: TextStyle(
                    color: Colors.white, // Text color
                    fontSize: 10, // Text size
                    fontWeight: FontWeight.bold, // Font weight
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
                        ],
                      ),
                      Text("Sarang",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SvgPicture.asset(
                        "assets/profile_coin.svg",
                        width: 22,
                        height: 22,
                      ),
                    ],
                  ),
                  // 3rd Place
                  _buildTopPlayer(
                      "Rahul Kumar", "3566", "assets/avatar3.png", 3),
                ],
              ),
            ),
            // Leaderboard List
            Expanded(
              child: ListView.builder(
                itemCount: 30, // Adjust for actual list size
                itemBuilder: (context, index) {
                  return _buildLeaderboardTile(
                      index + 1,
                      "Sneha",
                      "assets/avatar4.png",
                      (index + 1) == 28 ? 180 : 3000 - index * 100,
                      index + 1 == 28,
                      context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopPlayer(String name, String coins, String avatar, int rank) {
    return Column(
      children: [
        Stack(
          children: [

            Container(
              width: 80, // Diameter = radius * 2 + border width
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.appButtonColors, // Border color
                  width: 4.0, // Border width
                ),
              ),
              child: CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage("assets/avatar1.png"),
              ),
            ),

            Positioned(
              top:70,
              right: 30,
              child: Container(
                width: 20, // Adjust width and height for the circle size
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.appButtonColors, // Background color
                  shape: BoxShape.circle, // Makes the container round
                ),
                alignment:
                    Alignment.center, // Centers the text inside the container
                child: Text(
                  '1', // Text to display
                  style: TextStyle(
                    color: Colors.white, // Text color
                    fontSize: 10, // Text size
                    fontWeight: FontWeight.bold, // Font weight
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        SvgPicture.asset(
          "assets/profile_coin.svg",
          width: 22,
          height: 22,
        ),
      ],
    );
  }

  Widget _buildLeaderboardTile(int rank, String name, String avatar, int coins,
      bool isHighlighted, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, '/pointsHistoryScreen');
        },
        child: Container(
          decoration: BoxDecoration(
            color: isHighlighted
                ? AppColors.appButtonColors.withOpacity(0.2)
                : Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1), // Shadow color
                blurRadius: 5, // Spread of the shadow
                offset: Offset(0, 3), // Offset of the shadow
              ),
            ],

            borderRadius:
                BorderRadius.circular(8), // Optional for rounded corners
          ),
          child: ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "$rank",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 16),
                CircleAvatar(
                  backgroundImage: AssetImage(avatar),
                ),
              ],
            ),
            title: Text(name),
            trailing: SvgPicture.asset(
              "assets/profile_coin.svg",
              width: 22,
              height: 22,
            ),
          ),
        ),
      ),
    );
  }
}
