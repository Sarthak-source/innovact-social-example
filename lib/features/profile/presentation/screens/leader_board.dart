import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';

class LeaderboardScreen extends HookWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 2);

    // Hook for tracking the current tab index
    final currentTabIndex = useState(0);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: SizedBox.shrink(),
        centerTitle: false,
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: GestureDetector(
                child: const Icon(Icons.chevron_left),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
            TabBar(
              onTap: (value) {
                currentTabIndex.value = value;
              },
              indicatorSize: TabBarIndicatorSize.tab,
              tabAlignment: TabAlignment.fill,
              controller: tabController,
              labelColor: const Color.fromRGBO(15, 111, 255, 1),
              //unselectedLabelColor: Colors.grey,
              indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
              indicatorWeight: 4.0,
              tabs: const [
                Tab(text: 'About'),
                Tab(text: 'Projects'),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [leaderBoard(), myPoint()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Column leaderBoard() {
    return Column(
      children: [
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
                        height: 135,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.appButtonColors, // Border color
                            width: 4.0, // Border width
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage("assets/avatar1.png"),
                        ),
                      ),
                      Positioned(
                        top: -12,
                        child: Image.asset('assets/crown.png',height: 40,width: 40)
                      ),
                      Positioned(
                        top: 104,
                        right: 40,
                        child: Container(
                          width:
                              20, // Adjust width and height for the circle size
                          height: 20,
                          decoration: BoxDecoration(
                            color:
                                AppColors.appButtonColors, // Background color
                            shape: BoxShape.circle, // Makes the container round
                          ),
                          alignment: Alignment
                              .center, // Centers the text inside the container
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
                  Text("Sarang", style: TextStyle(fontWeight: FontWeight.bold)),
                  SvgPicture.asset(
                    "assets/profile_coin.svg",
                    width: 22,
                    height: 22,
                  ),
                ],
              ),
              // 3rd Place
              _buildTopPlayer("Rahul Kumar", "3566", "assets/avatar3.png", 3),
            ],
          ),
        ),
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
    );
  }

  myPoint() {
    return Container(
      padding: EdgeInsets.only(top: 10),
      child: ListView.builder(
        itemCount: 5, // Replace with your list length
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(
                  color: Color(0xFFE0E8F2), // Border color
                  width: 1.0, // Border width
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/my_points.png', height: 50, width: 50),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Project Showcase",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Looking for a team for "devop"',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "+50 coins",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            //color: Colors.green,
                          ),
                        ),
                        SizedBox(height: 4),
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0x3334FF89), // Background color
                            borderRadius:
                                BorderRadius.circular(8.0), // Rounded corners
                          ),
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical:
                                  4.0), // Padding for better text visibility
                          child: Text(
                            "earned",
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF00781A), // Text color
                            ),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "24 Aug 2024",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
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
              top: 70,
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
