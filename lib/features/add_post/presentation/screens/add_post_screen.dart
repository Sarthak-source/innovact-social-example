import 'dart:developer';
import 'dart:io'; // Import for File

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/core/extensions/responsive_ext.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';
import 'package:myapp/features/add_post/presentation/widgets/bottom_part.dart';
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
                        const Text(
                          "Give your project a title",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: context.height * 0.6,
                          child: Column(
                            children: [
                              TextField(
                                controller: titleController,
                                decoration: const InputDecoration(
                                  hintText: "Enter project title",
                                  border: InputBorder.none,
                                ),
                                maxLength: 100,
                                onChanged: (value) {
                                  context
                                      .read<PostBloc>()
                                      .add(UpdateTitleEvent(value));
                                },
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
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0),
                                          child: Card(
                                            elevation: 4,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Stack(
                                                children: [
                                                  // Background Image
                                                  Image.file(
                                                    File(state.imageUrl[index]),
                                                    height:
                                                        200, // Adjust image size as needed
                                                    width: context.width - 80,
                                                    fit: BoxFit.cover,
                                                  ),

                                                  // Close Button
                                                  Positioned(
                                                    top: 8,
                                                    right: 8,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        log('Removing image at index: $index');

                                                        state.imageUrl
                                                            .removeAt(index);
                                                        //log('Updated images: $updatedImages'); // Debug print
                                                        context.read<PostBloc>().add(
                                                            UpdateImageUrlEvent(
                                                                state
                                                                    .imageUrl));
                                                      },
                                                      child: CircleAvatar(
                                                        radius: 12,
                                                        backgroundColor: Colors
                                                            .white
                                                            .withOpacity(0.8),
                                                        child: const Icon(
                                                          Icons.close,
                                                          color: Colors.red,
                                                          size: 20,
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                                  // "Add" Button Overlay
                                                  Positioned(
                                                    bottom: 8,
                                                    right: 8,
                                                    child: ElevatedButton.icon(
                                                      onPressed: () {
                                                        context
                                                            .read<PostBloc>()
                                                            .pickImage(context);
                                                      },
                                                      icon: SvgIconWidget(
                                                        assetName:
                                                            'assets/add_image.svg',
                                                        size: 15,
                                                      ),
                                                      label: const Text("Add"),
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                        elevation: 2,
                                                        minimumSize:
                                                            Size(50, 30),
                                                        backgroundColor: Colors
                                                            .white
                                                            .withOpacity(0.8),
                                                        foregroundColor:
                                                            Colors.black,
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 20),
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(20),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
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
