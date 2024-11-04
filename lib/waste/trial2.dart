import 'package:flutter/material.dart';
import 'package:myapp/services/api_service.dart';


class Trial2 extends StatefulWidget {
  const Trial2({super.key});

  @override
  _Trial2State createState() => _Trial2State();
}

class _Trial2State extends State<Trial2> {
  final ApiService apiService = ApiService();
  String projectDescription = "Loading...";

  @override
  void initState() {
    super.initState();
    _fetchProjectDescription();
  }

  Future<void> _fetchProjectDescription() async {
    List<dynamic> projects = await apiService.fetchAllProjects();
    if (projects.isNotEmpty) {
      setState(() {
        projectDescription = projects[1]["description"]; // Display description of the first project
      });
    } else {
      setState(() {
        projectDescription = "No project descriptions found.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Project Descriptions")),
      body: Center(
        child: Text(
          projectDescription,
          style: TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

