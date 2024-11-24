import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';

class Step5TeamRoleScreen extends StatelessWidget {
  final TextEditingController roleController = TextEditingController();

  Step5TeamRoleScreen({super.key});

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
              "Team member",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(
                hintText: "Enter role (e.g., CTO)",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                context.read<PostBloc>().add(UpdateTeamRoleEvent(value));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // You can add team member details here as additional functionality
                Navigator.pushNamed(
                    context, '/mentor-skills'); // Navigate to the next screen
              },
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}

