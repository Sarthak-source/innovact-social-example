import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';

class Step3KeywordsScreen extends StatelessWidget {
  final TextEditingController keywordsController = TextEditingController();

  Step3KeywordsScreen({super.key});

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
              "Add keywords",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: keywordsController,
              decoration: const InputDecoration(
                hintText: "Enter keywords separated by commas",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                context.read<PostBloc>().add(UpdateKeywordsEvent(value.split(',').map((e) => e.trim()).toList()));
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/status'); // Navigate to the next screen
              },
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}


