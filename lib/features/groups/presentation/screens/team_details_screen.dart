import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/features/groups/presentation/widgets/chat_screen.dart';
import 'package:myapp/features/groups/presentation/widgets/document_screen.dart';
import 'package:myapp/features/groups/presentation/widgets/members_screen.dart';
import 'package:myapp/features/groups/presentation/widgets/request_screen.dart';

class TeamDetailsScreen extends StatefulWidget {
  const TeamDetailsScreen({super.key});

  @override
  TeamDetailsScreenState createState() => TeamDetailsScreenState();
}

class TeamDetailsScreenState extends State<TeamDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 30,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Team Details"),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 10),
            width: 38, // Ensures the container is a perfect circle
            height: 38, // Same as width
            decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1), // Grey color
              shape: BoxShape.circle, // Makes it circular
            ),
            child: IconButton(
              icon: const SvgIconWidget(
                assetName: 'assets/notification.svg',
                size: 18, // Size of the icon
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Team Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Container(
              decoration: BoxDecoration(color: Color(0xFFF9F9F9)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: AssetImage(
                              'assets/team_image.jpg'), // Replace with your image
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "DevPlatform by SOS team",
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure international transaction",
                                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                        
                      ],
                    ),
                    DropdownButton<String>(
                      value: "ideation",
                      underline: Container(),
                      items: ["ideation", "development", "completed"]
                          .map((status) => DropdownMenuItem(
                                value: status,
                                child: Text(status),
                              ))
                          .toList(),
                      onChanged: (value) {},
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(),

          // Tab Bar
          TabBar(
            controller: _tabController,
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Theme.of(context).primaryColor,
            tabs: [
              Tab(text: "Chats"),
              Tab(text: "Members"),
              Tab(text: "Documents"),
              Tab(text: "Requests"),
            ],
          ),

          // Tab Bar View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                ChatsScreen(),
                MembersScreen(),
                DocumentsScreen(),
                RequestsScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
