import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';
import 'package:inovact/features/teams/presentation/widgets/team_card.dart';

import 'team_details_screen.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SearchAppBar(context: context),
      body: BlocBuilder<TeamsCubit, TeamsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.error != null) {
            return Center(
              child: Text(state.error!),
            );
          }

          if (state.teams.isEmpty) {
            return const Center(
              child: Text("No teams found"),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: state.teams.length,
            itemBuilder: (context, index) {
              final team = state.teams[index];
              return TeamCard(
                imagePath:
                    team.avatar, // Replace with dynamic team image if available
                title: team.name, // Assuming Team entity has a `name` field
                status: team.projects.isNotEmpty
                    ? team.projects.first.status
                    : team.ideas.first.status,
                avatars: team.teamMembers
                    .map((member) => member.user
                        .avatar) // Assuming members have an `avatar` property
                    .toList(),
                onTap: () {
                  context.read<TeamsCubit>().fetchOneTeams(team.id);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => TeamDetailsScreen(
                              
                              isIdea: team.projects.isNotEmpty ? false : true,
                            )),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
