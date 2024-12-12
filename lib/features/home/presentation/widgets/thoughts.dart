import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:inovact/features/home/presentation/widgets/post_card.dart';
import 'package:inovact/features/home/presentation/widgets/post_card_shimmer_loader.dart';

class ThoughtsView extends StatelessWidget {
  const ThoughtsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.isLoading) {
            return ListView.builder(
              itemCount: 4, // Adjust as needed
              itemBuilder: (context, index) {
                return PostCardShimmer();
              },
            );
          } else if (state.error != null) {
            log(state.error.toString());
            return Center(
              child: Text('Error: ${state.error}'),
            );
          } else if (state.thoughts.isEmpty) {
            return const Center(
              child: Text('No thoughts available'),
            );
          } else {
            return ListView.builder(
              itemCount: state.thoughts.length,
              itemBuilder: (context, index) {
                final thought = state.thoughts[index];
                //log(thought.title); // Assuming `thought` has a `title` field
                return PostCard(
                    showImage: false, // Adjust this as needed
                    project: thought, // Pass thought instead of project
                    onConnect: () {
                      context
                          .read<HomeCubit>()
                          .connectIdea(thought.user!['id'], context);
                    },
                    onDisconnect: () {
                    context
                        .read<HomeCubit>()
                        .removeIdeaConnection(thought.user!['id'], context);
                  },
                    onLike: () {
                      context.read<HomeCubit>().likeThought(
                          thought.id, thought.projectLikes, context);
                    },
                    type: PostType.thought);
              },
            );
          }
        },
      ),
    );
  }
}
