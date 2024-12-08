import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/features/groups/presentation/widgets/chat_screen.dart';
import 'package:inovact/features/groups/presentation/widgets/document_screen.dart';
import 'package:inovact/features/groups/presentation/widgets/members_screen.dart';
import 'package:inovact/features/groups/presentation/widgets/request_screen.dart';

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
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Container(
              decoration: BoxDecoration(
                  color: Color(0xFFF9F9F9),
                  borderRadius: BorderRadius.circular(4)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 110, // Set the width
                          height: 90, // Set the height
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/rectangle_home.png'), // Replace with your image
                              fit: BoxFit
                                  .cover, // Ensures the image covers the box
                            ),
                            borderRadius: BorderRadius.circular(
                                8), // For rounded corners (optional)
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "DevPlatform by SOS team",
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w500),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Developing a pin-less UPI transaction app involves leveraging biometric authentication for secure international transaction",
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w300),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Container(
                      height: 25,
                      decoration: BoxDecoration(
                        color: const Color(0xFF33A837), // Background color
                        borderRadius: BorderRadius.circular(
                            20.0), // Adjust the radius as needed
                      ),

                      padding: const EdgeInsets.symmetric(
                          horizontal: 6.0,
                          vertical:
                              1.0), // Optional: adds padding inside the container
                      child: DropdownButton<String>(
                        value: "ideation",
                        padding: EdgeInsets.only(left: 10),

                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),

                        icon: const Icon(
                          Icons.arrow_drop_down, // Dropdown icon
                          color: Colors.white, // Icon color
                        ),

                        underline: Container(), // Removes the default underline
                        dropdownColor: const Color(
                            0xFF33A837), // Optional: Matches dropdown color with container
                        items: ["ideation", "development", "completed"]
                            .map((status) => DropdownMenuItem(
                                  value: status,
                                  child: Text(status),
                                ))
                            .toList(),
                        onChanged: (value) {
                          // Your logic here
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),

          // Tab Bar
          TabBar(
            controller: _tabController,
            labelColor: const Color.fromRGBO(15, 111, 255, 1),
            unselectedLabelColor: Colors.grey,
            indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
            tabAlignment: TabAlignment.fill,
            indicatorWeight: 4.0,
            //isScrollable: true,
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
                ConnectionsTab(),
                DocumentsScreen(),
                RequestsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
