// ignore_for_file: unused_import

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:myapp/features/home/presentation/widgets/key_word_chip.dart';
import 'package:myapp/features/home/presentation/widgets/post_card.dart';
import 'package:myapp/features/home/presentation/widgets/project_info.dart';
import 'package:myapp/features/profile/data/api_service.dart';

class ProjectsView extends StatefulWidget {
  const ProjectsView({super.key});

  @override
  State<ProjectsView> createState() => _ProjectsViewState();
}

class _ProjectsViewState extends State<ProjectsView> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    sample();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(showImage: true,), // Reusable project card widget
        PostCard() // Another instance of ProjectCard
        // You can add more ProjectCard() widgets if needed
      ],
    );
  }

  Future<void> sample() async {
    await ApiService().fetchAllProject(context: context);
  }
}
