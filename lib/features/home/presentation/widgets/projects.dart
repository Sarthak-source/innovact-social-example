import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:inovact/features/home/presentation/widgets/post_card.dart';
import 'package:inovact/features/home/presentation/widgets/post_card_shimmer_loader.dart';

class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.isLoading) {
          return ListView.builder(
            itemCount: 4,
            itemBuilder: (context, index) {
              return PostCardShimmer();
            },
          );
        } else if (state.error != null) {
          log(state.error.toString());
          return Center(child: Text('Error: ${state.error}'));
        } else if (state.projects.isEmpty) {
          return const Center(child: Text('No projects available'));
        } else {
          return ListView.builder(
            itemCount: state.projects.length,
            itemBuilder: (context, index) {
              final project = state.projects[index];
              log(project.completed.toString());
              return PostCard(
                  showImage: true, // Adjust this as needed
                  onConnect: () {
                    context
                        .read<HomeCubit>()
                        .connectProject(project.user!['id'], context);
                  },
                  onDisconnect: () {
                    context
                        .read<HomeCubit>()
                        .removeProjectConnection(project.user!['id'], context);
                  },
                  project: project,
                  onLike: () {
                    context
                        .read<HomeCubit>()
                        .likeProject(project.id, project.projectLikes, context);
                  },
                  type: PostType.project);
            },
          );
        }
      },
    );
  }
}
