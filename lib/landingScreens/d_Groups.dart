import 'package:flutter/material.dart';
import 'package:myapp/homeScreens/projects.dart';
import 'package:myapp/models/projectModel.dart';


class Group extends StatefulWidget {
  const Group({super.key});

  @override
  State<Group> createState() => _GroupState();
}

class _GroupState extends State<Group> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
             backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
       
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Go back to the previous page
            Navigator.pop(context);
          },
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
      ),
      body: ListView(
        children:  [Text("Post project card")],
      ),
    );
  }
}
