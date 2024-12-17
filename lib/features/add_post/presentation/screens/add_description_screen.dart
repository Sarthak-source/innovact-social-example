import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';

class Step2DescriptionScreen extends StatelessWidget {
  final TextEditingController descriptionController = TextEditingController();

  Step2DescriptionScreen({super.key});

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
              "Describe your project",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                hintText: "Enter project description",
                border: OutlineInputBorder(),
              ),
              maxLength: 500,
              maxLines: 5,
              onChanged: (value) {
                context.read<PostBloc>().add(UpdateDescriptionEvent(value));
              },
            ),
            const Spacer(),
            const Spacer(),
            BottomPart(
              offstage: false,
              onPressed: () {
                Navigator.pushNamed(context, '/keywords');
              },
            ),
            
          ],
        ),
      ),
    );
  }
}







