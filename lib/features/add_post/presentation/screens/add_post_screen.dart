import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/extensions/responsive_ext.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:myapp/features/add_post/presentation/widgets/add_post_type.dart';
import 'package:myapp/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:myapp/features/add_post/presentation/widgets/post_image_card.dart';
import 'package:myapp/features/add_post/presentation/widgets/progress_indicator.dart';

class Step1TitleScreen extends StatelessWidget {
  const Step1TitleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostBloc, PostState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Color(0xFFF4F4F4),
          appBar: AppBar(
            title: const Text("Post"),
            centerTitle: false,
            leadingWidth: 10,
            leading: SizedBox.shrink(),
            elevation: 0,
            backgroundColor: Color(0xFFF4F4F4),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white, // Background color
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(8) ,topRight: Radius.circular(8))   , // Rounded corners
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey
                            .withOpacity(0.2), // Top shadow with higher opacity
                        offset:
                            Offset(0, -4), // Shadow on top (negative y-axis)
                        blurRadius: 4, // Smoother top shadow
                        spreadRadius: 1, // Slight spread on top
                      ),
                      BoxShadow(
                        color: Colors.grey
                            .withOpacity(0.1), // Lighter shadow on sides
                        offset: Offset(-2, 0), // Shadow on the left side
                        blurRadius: 2, // Smoother left shadow
                        spreadRadius: 1, // Slight spread for the sides
                      ),
                      BoxShadow(
                        color: Colors.grey
                            .withOpacity(0.1), // Same shadow for the right side
                        offset: Offset(2, 0), // Shadow on the right side
                        blurRadius: 2,
                        spreadRadius: 1,
                      ),
                    ],
                  ),

                  //elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                            ShareProjectButton(),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ProgressIndicatorWidget(
                          currentStep: state.currentStep,
                          numberOfSteps: state.numberOfSteps,
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          height: context.height * 0.6,
                          child: Column(
                            children: [
                              TextField(
                                controller:
                                    context.read<PostBloc>().titleController,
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

                              if (state.title != '')
                                TextField(
                                  controller: context
                                      .read<PostBloc>()
                                      .descriptionController,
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
                                        return PostImageCard(index: index);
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
