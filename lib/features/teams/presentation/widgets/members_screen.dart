import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';

class ConnectionsTab extends StatelessWidget {
  final List<TeamMember> teamMember;
  final int teamId;
  const ConnectionsTab(
      {super.key, required this.teamMember, required this.teamId});

  @override
  Widget build(BuildContext context) {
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

                return ListTile(
                  leading: CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(
                        member.user.avatar), // Replace with network image URL
                  ),
                  title:
                      Text('${member.user.firstName} ${member.user.lastName}'),
                  subtitle: Text(
                    member.admin
                        ? 'Admin'
                        : member.role, // You can customize this
                    style: TextStyle(color: Color(0xFFADB5BD), fontSize: 12),
                  ),
                  trailing: BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      if (state.profileData!['id'] == member.user.id) {
                        return SizedBox();
                      } else {
                        return PopupMenuButton(
                            color: Colors.white,
                            itemBuilder: (ctx) {
                              return [
                                PopupMenuItem(
                                  child: member.admin
                                      ? Text('Dismiss as Admin')
                                      : Text('Make team Admin'),
                                  onTap: () {
                                    context
                                        .read<TeamsCubit>()
                                        .toggleAdmin(teamId, member.user.id);
                                  },
                                ),
                                PopupMenuItem(
                                  child: Text('Remove from team'),
                                  onTap: () {
                                    showDialog(
                                        context: context,
                                        builder: (ctx) {
                                          return AlertDialog(
                                            backgroundColor: Colors.white,
                                            actionsAlignment:
                                                MainAxisAlignment.spaceAround,
                                            title: Text(
                                              'Are you sure you want to remove ?',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(fontSize: 20),
                                            ),
                                            content: Text(
                                              'This member will be permanently removed',
                                              textAlign: TextAlign.center,
                                            ),
                                            actions: [
                                              ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text('Cancel')),
                                              ElevatedButton(
                                                  onPressed: () {
                                                    context
                                                        .read<TeamsCubit>()
                                                        .deleteMember(teamId,
                                                            member.user.id);
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text('Remove',
                                                      style: TextStyle(
                                                          color: Colors.red))),
                                            ],
                                          );
                                        });
                                  },
                                ),
                              ];
                            });
                      }
                    },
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
