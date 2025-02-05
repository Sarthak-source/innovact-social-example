import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/functions/date_services.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/features/profile/domain/entities/leader_board.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_state.dart';
import 'package:inovact/features/profile/presentation/widgets/coin_widget.dart';
import 'package:inovact/features/profile/presentation/widgets/edit_container.dart';
import 'package:recase/recase.dart';

class LeaderboardScreen extends HookWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 2);

    // Hook for tracking the current tab index
    final currentTabIndex = useState(0);
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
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
                    Tab(text: 'Leaderboard'),
                    Tab(text: 'Points History'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    controller: tabController,
                    children: [leaderBoard(), myPoint(context)],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Column leaderBoard() {
    return Column(
      children: [
        BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, state) {
            if (state.isLoading) {
              return SizedBox();
            }
            if (context.read<ProfileScreenCubit>().leaderBoard.isEmpty) {
              return Center(child: Text("No data available."));
            }
            return Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // 2nd Place
                  _buildTopPlayer(
                      '${context.read<ProfileScreenCubit>().leaderBoard[1].firstName} ${context.read<ProfileScreenCubit>().leaderBoard[1].lastName}',
                      context
                          .read<ProfileScreenCubit>()
                          .leaderBoard[1]
                          .points
                          .toString(),
                      context.read<ProfileScreenCubit>().leaderBoard[1].avatar,
                      2),
                  // 1st Place
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                                color:
                                    AppColors.appButtonColors, // Border color
                                width: 4.0, // Border width
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 50,
                              backgroundImage: NetworkImage(context
                                  .read<ProfileScreenCubit>()
                                  .leaderBoard[0]
                                  .avatar),
                            ),
                          ),
                          Positioned(
                              top: -12,
                              child: Image.asset('assets/crown.png',
                                  height: 40, width: 40)),
                          Positioned(
                            top: 104,
                            right: 40,
                            child: Container(
                              width:
                                  20, // Adjust width and height for the circle size
                              height: 20,
                              decoration: BoxDecoration(
                                color: AppColors
                                    .appButtonColors, // Background color
                                shape: BoxShape
                                    .circle, // Makes the container round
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
                      Text(
                          '${context.read<ProfileScreenCubit>().leaderBoard[0].firstName} ${context.read<ProfileScreenCubit>().leaderBoard[0].lastName}',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(
                        height: 5,
                      ),
                      // CoinWidget(
                      //   iconPath: "assets/profile_coin.svg", // Your icon path
                      //   label:
                      //       '${context.read<ProfileScreenCubit>().leaderBoard[0].points}',
                      //   onPressed: () {
                      //     // Define the action when the icon is pressed
                      //     log("Icon pressed!");
                      //   },
                      // ),
                      // Row(
                      //   children: [
                      // Text(context
                      //     .read<ProfileScreenCubit>()
                      //     .leaderBoard[0]
                      //     .points
                      //         .toString()),
                      //     const SizedBox(
                      //       width: 5,
                      //     ),
                      //     SvgPicture.asset(
                      //       "assets/profile_coin.svg",
                      //       width: 22,
                      //       height: 22,
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                  // 3rd Place
                  _buildTopPlayer(
                      '${context.read<ProfileScreenCubit>().leaderBoard[2].firstName} ${context.read<ProfileScreenCubit>().leaderBoard[2].lastName}',
                      context
                          .read<ProfileScreenCubit>()
                          .leaderBoard[2]
                          .points
                          .toString(),
                      context.read<ProfileScreenCubit>().leaderBoard[2].avatar,
                      3),
                ],
              ),
            );
          },
        ),
        BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
          builder: (context, state) {
            return Expanded(
              child: ListView.builder(
                itemCount: context
                    .read<ProfileScreenCubit>()
                    .leaderBoard
                    .length, // Adjust for actual list size
                itemBuilder: (context, index) {
                  return _buildLeaderboardTile(
                      index + 1,
                      context.read<ProfileScreenCubit>().leaderBoard[index],
                      context);
                },
              ),
            );
          },
        ),
      ],
    );
  }

  myPoint(BuildContext context) {
    return BlocBuilder<ProfileScreenCubit, ProfileScreenState>(
      builder: (context, state) {
        if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        return Container(
          padding: EdgeInsets.only(top: 10),
          child: ListView.builder(
            itemCount: context.read<ProfileScreenCubit>().activity.length,
            itemBuilder: (context, index) {
              final data = context.read<ProfileScreenCubit>().activity[index];
              List<String> titleSubTitle =
                  context.read<ProfileScreenCubit>().getActivityData(data);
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
                    padding: const EdgeInsets.all(5.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              titleSubTitle[0].titleCase,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${data.points.toString()} coins',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                //color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              titleSubTitle[1],
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: data.direction == 'positive'
                                    ? Color(0x3334FF89)
                                    : Color.fromARGB(
                                        51, 255, 52, 52), // Background color
                                borderRadius: BorderRadius.circular(
                                    8.0), // Rounded corners
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical:
                                      4.0), // Padding for better text visibility
                              child: Text(
                                data.direction == 'positive'
                                    ? "Earned"
                                    : "Deducted",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: data.direction == 'positive'
                                      ? Color(0xFF00781A)
                                      : Colors.red, // Text color
                                ),
                              ),
                            ),
                          ],
                        ),
                        // SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const SizedBox(),
                            Text(
                              DateServices.getTimeAgo(
                                  data.timestamp.toString()),
                              style: TextStyle(
                                fontSize: 12,
                                color: const Color(0xFF3d8bff),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                    // child: Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     // Image.asset('assets/my_points.png',
                    //     //     height: 20, width: 20),
                    //     SizedBox(width: 16),
                    //     Expanded(
                    //       child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         mainAxisAlignment: MainAxisAlignment.center,
                    //         children: [
                    // Text(
                    //   titleSubTitle[0].titleCase,
                    //   style: TextStyle(
                    //     fontSize: 16,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                    //           SizedBox(height: 4),
                    // Text(
                    //   titleSubTitle[1],
                    //   style: TextStyle(
                    //     fontSize: 14,
                    //     color: Colors.grey[700],
                    //   ),
                    // ),
                    //         ],
                    //       ),
                    //     ),
                    //     Column(
                    //       crossAxisAlignment: CrossAxisAlignment.end,
                    //       children: [
                    // Text(
                    //   '${data.points.toString()} coins',
                    //   style: TextStyle(
                    //     fontSize: 14,
                    //     fontWeight: FontWeight.w500,
                    //     //color: Colors.green,
                    //   ),
                    // ),
                    //         SizedBox(height: 4),
                    // Container(
                    //   decoration: BoxDecoration(
                    //     color: data.direction == 'positive'
                    //         ? Color(0x3334FF89)
                    //         : Color.fromARGB(
                    //             51, 255, 52, 52), // Background color
                    //     borderRadius: BorderRadius.circular(
                    //         8.0), // Rounded corners
                    //   ),
                    //   padding: EdgeInsets.symmetric(
                    //       horizontal: 5,
                    //       vertical:
                    //           4.0), // Padding for better text visibility
                    //   child: Text(
                    //     data.direction == 'positive'
                    //         ? "Earned"
                    //         : "Deducted",
                    //     style: TextStyle(
                    //       fontSize: 14,
                    //       color: data.direction == 'positive'
                    //           ? Color(0xFF00781A)
                    //           : Colors.red, // Text color
                    //     ),
                    //   ),
                    // ),
                    //         SizedBox(height: 4),
                    // Text(
                    //   DateServices.getTimeAgo(
                    //       data.timestamp.toString()),
                    //   style: TextStyle(
                    //     fontSize: 12,
                    //     color: Colors.grey,
                    //   ),
                    // ),
                    //       ],
                    //     ),
                    //   ],
                    // ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildTopPlayer(String name, String coins, String avatar, int rank) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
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
                backgroundImage: NetworkImage(avatar),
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
                  rank.toString(), // Text to display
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
        // CoinWidget(
        //   iconPath: "assets/profile_coin.svg", // Your icon path
        //   label: coins,
        //   onPressed: () {
        //     // Define the action when the icon is pressed
        //     log("Icon pressed!");
        //   },
        // ),
      ],
    );
  }

  Widget _buildLeaderboardTile(
      int index, LeaderBoardEntity data, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: GestureDetector(
        onTap: () {
          // Navigator.pushNamed(context, '/pointsHistoryScreen');
        },
        child: Container(
          decoration: BoxDecoration(
            color: false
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
                  index.toString(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(width: 16),
                CircleAvatar(
                  backgroundImage: NetworkImage(data.avatar),
                ),
              ],
            ),
            title: Text('${data.firstName} ${data.lastName}'),
            trailing: CoinWidget(
              iconPath: "assets/profile_coin.svg", // Your icon path
              label: data.points.toString(),
              onPressed: () {
                // Define the action when the icon is pressed
                log("Icon pressed!");
              },
            ),
          ),
        ),
      ),
    );
  }
}
