import 'package:flutter/material.dart';
import 'package:myapp/features/home/presentation/idea.dart';
import 'package:myapp/features/home/presentation/projects.dart';
import 'package:myapp/features/home/presentation/thoughts.dart';
import 'package:myapp/features/profile/presentation/profile.dart';


// Main HomePage widget, a StatefulWidget
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// State class for HomePage
class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController; // Controller for the TabBar

  @override
  void initState() {
    super.initState();
    // Initialize the TabController with 3 tabs
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    // Dispose of the TabController when not needed
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Set the AppBar background color
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        
        // Leading icon that navigates to ProfileScreen when tapped
        leading: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfileScreen()),
            );
          },
          child: Container(
            margin: const EdgeInsets.fromLTRB(15, 10, 0, 5),
            child: const CircleAvatar(
              backgroundImage: AssetImage('assets/Group 198.png'),
              radius: 20,
            ),
          ),
        ),

        // Title search bar
        title: Container(
          height: 35,
          margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(242, 242, 242, 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Container(
              margin: const EdgeInsets.fromLTRB(0, 5, 15, 4),
              child: TextField(
                textAlignVertical: TextAlignVertical(y: 1),
                
             // Center-aligns the text
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey,),
                  hintText: 'Search',
                  hintStyle: TextStyle(color: Colors.grey,),
                
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none, // Removes border line
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 10), // Adjust padding
                ),
              ),
            ),
          )
        ),

        // Action button for notifications
        actions: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1),
              borderRadius: BorderRadius.circular(22),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: Colors.black, // Notification icon color
              ),
              onPressed: () {}, // Placeholder for notification action
            ),
          ),
        ],

        // TabBar at the bottom of the AppBar
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xff0047AF), // Selected tab color
          unselectedLabelColor: Colors.grey, // Unselected tab color
          indicatorColor: const Color(0xff0F6FFF), // Indicator color
          indicatorWeight: 4.0, // Thickness of the indicator line

          // Define the tabs
          tabs: const [
            Tab(text: "Projects"), // First tab
            Tab(text: "Ideas"),    // Second tab
            Tab(text: "Thoughts"),  // Third tab
            SizedBox(), // Placeholder for the fourth tab (empty)
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController, // Link the TabController here too
        children: const [
          ProjectsView(), // Content for the Projects tab
          IdeasView(),    // Content for the Ideas tab
          ThoughtsView(), // Content for the Thoughts tab
          SizedBox(),
        ],
      ),
    );
  }
}
