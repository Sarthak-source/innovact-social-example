import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/sliver_tab.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/presentation/screens/base_info_screen.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';
import 'package:inovact/features/teams/presentation/widgets/chat_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/document_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/members_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/request_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/team_dropdowns.dart';
import 'package:recase/recase.dart';

class TeamDetailsScreen extends HookWidget {
  final int initialIndex;
  const TeamDetailsScreen({
    super.key,
     this.initialIndex=0,
  });

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 4,initialIndex: initialIndex);

    return BlocBuilder<TeamsCubit, TeamsState>(
      builder: (context, state0) {
        if (state0.isLoading) {
          return Scaffold(
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (state0.error != null) {
          return Scaffold(
            body: Center(
              child: Text(state0.error!),
            ),
          );
        }

        if (state0.teams.isEmpty) {
          return Scaffold(
            body: const Center(
              child: Text("No teams found"),
            ),
          );
        }
        return BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
          bool isAdmin = _checkAdminStatus(
              id: state.profileData!['id'],
              teamMembers: state0.team!.teamMembers);
          return Scaffold(
            body: CustomScrollView(
              slivers: [
                // SliverAppBar
                SliverAppBar(
                  elevation: 0,
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  pinned: true,
                  leading: IconButton(
                    icon: SvgIconWidget(
                      assetName: 'assets/back_icon.svg',
                      size: 30,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  title: const Text("Team Details"),
                  actions: [
                    Container(
                      margin: const EdgeInsets.only(right: 10),
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(242, 242, 242, 1),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const SvgIconWidget(
                          assetName: 'assets/notification.svg',
                          size: 18,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),

                // SliverToBoxAdapter for Team Header
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Container(
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F9F9),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 110,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: NetworkImage(state0.team!.avatar),
                                      fit: BoxFit.cover,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state0.team!.name,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      _buildDescriptionWidget(
                                          context,
                                          state0.team!.projects.isEmpty
                                              ? state0
                                                  .team!.ideas[0].description
                                              : state0.team!.projects[0]
                                                  .description,
                                          state0),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Container(
                              height: 25,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 231, 229, 229),
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6.0,
                                vertical: 1.0,
                              ),
                              child: state0.team!.projects.isEmpty
                                  ? IdeaStatusDropdown(
                                      initialValue:
                                          state0.team!.ideas.first.status,
                                      onStatusChanged: (value) {
                                        context
                                            .read<TeamsCubit>()
                                            .updateIdeaStatus(
                                                state0.team!.ideas.first.id,
                                                value);
                                      })
                                  : ProjectStatusDropdown(
                                      initialValue:
                                          state0.team!.projects.first.status,
                                      onStatusChanged: (value) {
                                        context
                                            .read<TeamsCubit>()
                                            .updateProjectStatus(
                                                state0.team!.projects.first.id,
                                                value);
                                      }),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // SliverPersistentHeader for TabBar
                SliverPersistentHeader(
                  pinned: true,
                  delegate: SliverAppBarDelegate(
                    TabBar(
                      
                      controller: tabController,
                      tabAlignment: TabAlignment.center,
                      labelColor: const Color.fromRGBO(15, 111, 255, 1),
                      unselectedLabelColor: Colors.grey,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
                      indicatorWeight: 4.0,
                      tabs: [
                        Tab(text: "Members"),
                        Tab(text: "Chats"),
                        Tab(text: "Documents"),
                        isAdmin ? Tab(text: "Requests") : SizedBox.shrink(),
                      ],
                    ),
                  ),
                ),
                // SliverFillRemaining for TabBarView
                SliverFillRemaining(
                  hasScrollBody: true,
                  fillOverscroll: false,
                  child: Padding(
                    padding:
                        const EdgeInsets.only(top: 0), // Remove any top padding
                    child: TabBarView(
                      controller: tabController,
                      children: [
                        ConnectionsTab(
                          teamMember: state0.team!.teamMembers,
                          teamId: state0.team!.id,
                        ),
                        ChatsScreen(),
                        DocumentsScreen(
                            documents: state0.team!.teamDocuments,
                            teamId: state0.team!.id),
                        isAdmin
                            ? RequestsTab(
                                teamId: state0.team!.id,
                                teamRequests: state0.team!.teamRequests)
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        });
      },
    );
  }

  _buildDescriptionWidget(
      BuildContext context, String description, TeamsState state0) {
    return Row(
      children: [
        Expanded(
          child: Text(
            description.length > 50
                ? '${description.substring(0, 50)}...'
                : description.isEmpty
                    ? 'No description'
                    : description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
        if (description.length > 50)
          TextButton(
            onPressed: () {
              // Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
              //   return ProjectInfo(
              //       project: BaseProject(
              //           id: team.projects[0].id,
              //           connectionStatus: team.projects[0].status,
              //           projectLikes: team.projects.l,
              //           hasLiked: hasLiked,
              //           completed: completed,
              //           createdAt: createdAt,
              //           updatedAt: updatedAt));
              // }));
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'Read more',
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  bool _checkAdminStatus(
      {required int id, required List<TeamMember> teamMembers}) {
        for(int i =0;i<teamMembers.length;i++){
          if(teamMembers[i].user.id==id){
            if(teamMembers[i].admin){
              return true;
            }
          }
        }
    return false;
  }
}
