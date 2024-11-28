import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';

class Step6MentorSkillsScreen extends StatelessWidget {
  final TextEditingController mentorSkillsController = TextEditingController();

  Step6MentorSkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Enter mentor skills",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: mentorSkillsController,
              decoration: const InputDecoration(
                hintText: "Enter mentor skills",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                context.read<PostBloc>().add(UpdateMentorSkillsEvent(value));
              },
            ),
            const Spacer(),
            BottomPart(
              onPressed: () {
                Navigator.pushNamed(context, '/confirmation');
              },
            ),
            
          ],
        ),
      ),
    );
  }
}

