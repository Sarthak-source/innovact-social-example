import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';

class Step4StatusScreen extends StatelessWidget {
  const Step4StatusScreen({super.key});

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
              "Project status",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButton<String>(
              value: context.read<PostBloc>().state.status,
              onChanged: (value) {
                context.read<PostBloc>().add(UpdateStatusEvent(value ?? 'Just started'));
              },
              items: const [
                DropdownMenuItem(value: 'Just started', child: Text('Just started')),
                DropdownMenuItem(value: 'In progress', child: Text('In progress')),
                DropdownMenuItem(value: 'Completed', child: Text('Completed')),
                DropdownMenuItem(value: 'Near completion', child: Text('Near completion')),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/team-role'); // Navigate to the next screen
              },
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}


