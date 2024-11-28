import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';

class Step7ConfirmationScreen extends StatelessWidget {
  const Step7ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PostBloc>().state;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Post"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              "Boom! Your project is live and ready to shine.",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text("Project Title: ${state.title}"),
            Text("Description: ${state.description}"),
            Text("Keywords: ${state.keywords.join(', ')}"),
            Text("Status: ${state.status}"),
            Text("Role: ${state.teamRole}"),
            Text("Mentor Skills: ${state.mentorSkills}"),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Final post action
              },
              child: const Text("Post"),
            ),
          ],
        ),
      ),
    );
  }
}
