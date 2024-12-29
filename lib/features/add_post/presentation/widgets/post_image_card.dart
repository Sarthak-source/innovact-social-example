import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/add_post/domain/entities/documents.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class PostImageCard extends StatelessWidget {
  //final PostState state;
  final int index;
  const PostImageCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              children: [
                // Background Image
                Image.file(
                  File(state.imageUrl[index].path!),
                  height: 200, // Adjust image size as needed
                  width: context.width - 75,
                  fit: BoxFit.cover,
                ),

                // Close Button
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      log('Removing image at index: $index');

                      final updatedImages = List<DocumentModel>.from(state.imageUrl)
                        ..removeAt(index);
                      context
                          .read<PostBloc>()
                          .add(UpdateImageUrlEvent(updatedImages));
                    },
                    child: CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.white.withValues(alpha: 0.8),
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
                      context.read<PostBloc>().pickImage(context);
                    },
                    icon: SvgIconWidget(
                      assetName: 'assets/add_image.svg',
                      size: 15,
                    ),
                    label: const Text("Add"),
                    style: ElevatedButton.styleFrom(
                      elevation: 2,
                      minimumSize: Size(50, 30),
                      backgroundColor: Colors.white.withValues(alpha: 0.8),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
