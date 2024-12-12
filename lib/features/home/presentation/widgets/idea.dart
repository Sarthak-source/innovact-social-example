import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:inovact/features/home/presentation/widgets/post_card.dart';
import 'package:inovact/features/home/presentation/widgets/post_card_shimmer_loader.dart';

class IdeasView extends StatelessWidget {
  const IdeasView({super.key});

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
          } else if (state.ideas.isEmpty) {
            return const Center(
              child: Text('No ideas available'),
            );
          } else {
            return ListView.builder(
              itemCount: state.ideas.length,
              itemBuilder: (context, index) {
                final idea = state.ideas[index];
                //log(idea.title); // Assuming `idea` has a `title` field
                return PostCard(
                  showImage: false, // Adjust this as needed
                  project: idea, // Pass idea instead of project
                  type: PostType.idea,
                  onConnect: () {
                    context
                        .read<HomeCubit>()
                        .connectIdea(idea.user!['id'], context);
                  },

                  onDisconnect: () {
                    context
                        .read<HomeCubit>()
                        .removeIdeaConnection(idea.user!['id'], context);
                  },
                  onLike: () {
                    context
                        .read<HomeCubit>()
                        .likeIdea(idea.id, idea.projectLikes, context);
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
