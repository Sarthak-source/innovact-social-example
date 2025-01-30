import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';

class ConnectionsTab extends StatelessWidget {
  final List<TeamMember> teamMember;
  const ConnectionsTab({super.key, required this.teamMember});

  @override
  Widget build(BuildContext context) {

    //TODO: ADMIN SHOW ONLY REOMVE MEMBER
    return BlocBuilder<TeamsCubit, TeamsState>(


     


      builder: (context, state) {
        
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: MediaQuery.removePadding(
            removeTop: true,
            context: context,
            child: ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              separatorBuilder: (context, index) => Divider(
                color: Colors.grey.shade300,
                thickness: 1,
              ),
              itemCount: teamMember.length,
              itemBuilder: (context, index) {
                final member = teamMember[index];

                 log("teamMember: ${member.role}");
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(
                        member.user.avatar), // Replace with network image URL
                  ),
                  title:
                      Text('${member.user.firstName} ${member.user.lastName}'),
                  subtitle: Text(
                     member.admin?'Admin':'',   // You can customize this
                    style: TextStyle(color: Color(0xFFADB5BD), fontSize: 12),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
