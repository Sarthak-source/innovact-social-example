import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/utils/snackbar.dart';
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
                Expanded(
                  child: PostContainer(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 10),
                        child: SizedBox(
                          height: context.height * 0.72,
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
                              const SizedBox(height: 5),
                              Hero(
                                tag: 'step',
                                child: ProgressIndicatorWidget(
                                  currentStep: state.currentStep,
                                  numberOfSteps: state.numberOfSteps,
                                ),
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                height: context.height * 0.6,
                                child: Column(
                                  children: [
                                    if ((state.type == 'Project' ||
                                        state.type == 'Idea'))
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: TextField(
                                          controller: context
                                              .read<PostBloc>()
                                              .titleController,
                                          decoration: InputDecoration(
                                            hintText:
                                                "Give your ${state.type} a title",
                                            hintStyle: TextStyle(
                                                fontSize: 24,
                                                color: Color(0xFFBDBDBD),
                                                fontWeight: FontWeight.w500),
                                            border: InputBorder.none,
                                          ),
                                          maxLength: 150,
                                          style: TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.w500),
                                          onChanged: (value) {
                                            context
                                                .read<PostBloc>()
                                                .add(UpdateTitleEvent(value));
                                          },
                                        ),
                                      ),
                      
                                    if ((state.title != '') ||
                                        state.type == 'Thought')
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10),
                                        child: TextField(
                                          controller: context
                                              .read<PostBloc>()
                                              .descriptionController,
                                          decoration: InputDecoration(
                                            hintText:
                                                "Describe your ${state.type}",
                                            hintStyle: TextStyle(
                                                fontSize: 20,
                                                color: Color(0xFFBDBDBD),
                                                fontWeight: FontWeight.w400),
                                            border: InputBorder.none,
                                          ),
                                          maxLength: 500,
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500),
                                          onChanged: (value) {
                                            context.read<PostBloc>().add(
                                                UpdateDescriptionEvent(value));
                                          },
                                        ),
                                      ),
                      
                                    if (state.isLinkFieldVisible &&
                                        (state.type == 'Project' ||
                                            state.type == 'Idea'))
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
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      vertical: 10.0,
                                                      horizontal: 10),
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
                                    if (state.imageUrl.isNotEmpty &&
                                        state.type == 'Project')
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
                  ),
                ),
                Hero(
                  tag: 'next',
                  child: BottomPart(
                    onPressed: () {
                      // Retrieve the title and description values
                      String title =
                          context.read<PostBloc>().titleController.text;
                      String description =
                          context.read<PostBloc>().descriptionController.text;

                      // Perform validation
                      if (title.isEmpty && state.type != 'Thought') {
                        // Show an error message for title using the custom showSnackbar function
                        showSnackbar('Title is required', context);
                        return; // Prevent navigation
                      }

                      if ((state.type == 'Project' || state.type == 'Idea') &&
                          description.isEmpty) {
                        // Show an error message for description using the custom showSnackbar function
                        showSnackbar('Description is required', context);
                        return; // Prevent navigation
                      }

                      // If validation passes, proceed based on the post type
                      if (state.type == 'Thought') {
                        context.read<PostBloc>().postContent(
                              context,
                              context
                                  .read<PostBloc>()
                                  .postTypeFromString(state.type ?? ''),
                            );

                        Navigator.pushNamed(context, '/confirmation');
                        context.read<PostBloc>().add(UpdateStepEvent(2));
                      } else {
                        Navigator.pushNamed(context, '/post-step-two');
                        context.read<PostBloc>().add(UpdateStepEvent(1));
                      }
                    },
                    offstage: false,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
