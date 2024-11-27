import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/extensions/responsive_ext.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';
import 'package:myapp/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:myapp/features/add_post/presentation/widgets/post_image_card.dart';
import 'package:myapp/features/add_post/presentation/widgets/progress_indicator.dart';

class Step1TitleScreen extends StatelessWidget {
  final TextEditingController titleController = TextEditingController();

  Step1TitleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostBloc, PostState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Post"),
            elevation: 0,
            backgroundColor: Colors.white,
            actions: [
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Card(
                  color: Colors.white,
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        ProgressIndicatorWidget(
                          currentStep: 1,
                          numberOfSteps: 3,
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: context.height * 0.6,
                          child: Column(
                            children: [
                              TextField(
                                controller: titleController,
                                decoration: const InputDecoration(
                                  hintText: "Give your project a title",
                                  border: InputBorder.none,
                                ),
                                maxLength: 100,
                                onChanged: (value) {
                                  context
                                      .read<PostBloc>()
                                      .add(UpdateTitleEvent(value));
                                },
                              ),
                              if (state.title.isEmpty)
                                TextField(
                                  controller: titleController,
                                  decoration: const InputDecoration(
                                    hintText: "Describe your project",
                                    border: InputBorder.none,
                                  ),
                                  maxLength: 100,
                                  onChanged: (value) {
                                    context
                                        .read<PostBloc>()
                                        .add(UpdateDescriptionEvent(value));
                                  },
                                ),

                              if (state.isLinkFieldVisible)
                                Padding(
                                  padding: const EdgeInsets.only(top: 16.0),
                                  child: TextField(
                                    onChanged: (value) {
                                      log('messsdfsdfsdfdage');
                                      context
                                          .read<PostBloc>()
                                          .add(UpdateLinkUrlEvent(value));
                                    },
                                    decoration: const InputDecoration(
                                      hintText: "Enter link URL",
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                ),
                              // Display the image if it exists
                              if (state.imageUrl.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 16.0),
                                  child: SizedBox(
                                    height:
                                        200, // Adjust height to fit your needs
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: state.imageUrl.length,
                                      itemBuilder: (context, index) {
                                        return PostImageCard(
                                            state: state, index: index);
                                      },
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                BottomPart(
                  onPressed: () {
                    Navigator.pushNamed(context, '/description');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
