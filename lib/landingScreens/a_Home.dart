import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/idea.dart';
import 'package:myapp/homeScreens/profile/profile.dart';
import 'package:myapp/homeScreens/projects.dart';
import 'package:myapp/homeScreens/thoughts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 4, vsync: this); // 3 is the number of tabs
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        leading: InkWell(
          onTap: () {
                     // Navigate to the Projects page when text is clicked
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>  ProfileScreen()),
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
        title: Container(
          height: 35,
          margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
          decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1),
              borderRadius: BorderRadius.circular(10)),
          child: Center(
            child: Container(
              margin: const EdgeInsets.fromLTRB(0, 10, 15, 4),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
                color: const Color.fromRGBO(242, 242, 242, 1),
                borderRadius: BorderRadius.circular(22)),
            child: IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: Colors.black,
              ),
              onPressed: () {},
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,

          labelColor: const Color.fromRGBO(15, 111, 255, 1),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
          // dividerColor: Colors.blue,
          indicatorWeight: 4.0,

          tabs: const [
            Tab(text: "Projects"),
            Tab(text: "Ideas"),
            Tab(text: "Thoughts"),
            SizedBox(),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController, // Link the TabController here too
        children: const [
          ProjectsView(),
          IdeasView(),
          ThoughtsView(),
        ],
      ),
    );
  }
}
