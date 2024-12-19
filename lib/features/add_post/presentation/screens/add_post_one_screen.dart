import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/add_post_type.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_image_card.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class PostStepOne extends StatelessWidget {
  const PostStepOne({super.key});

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
                PostContainer(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 10),
                    child: SizedBox(
                      height: context.height*0.72,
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
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 10),
                                  child: TextField(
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
                                ),
                      
                                if (state.title != '')
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    child: TextField(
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
                                  ),
                      
                                if (state.isLinkFieldVisible)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 16.0, left: 12, right: 12),
                                    child: SizedBox(
                                      height: 50,
                                      child: TextField(
                                        onChanged: (value) {
                                          log('messsdfsdfsdfdage');
                                          context
                                              .read<PostBloc>()
                                              .add(UpdateLinkUrlEvent(value));
                                        },
                                        decoration: InputDecoration(
                                          hintText: "Enter link URL",
                                          contentPadding: EdgeInsets.symmetric(
                                              vertical: 10.0, horizontal: 10),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                8.0), // Adjust the radius as needed
                                            borderSide: BorderSide(
                                              color: Color(0xFFABABAB),
                                              width: 1.5,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                                8.0), // Same radius for focused border
                                            borderSide: BorderSide(
                                              color: Color(0xFFABABAB),
                                              width: 1.5,
                                            ),
                                          ),
                                        ),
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
                ),
                BottomPart(
                  onPressed: () {
                    Navigator.pushNamed(context, '/post-step-two');
                  },
                  offstage: false,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
