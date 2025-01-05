import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/sliver_tab.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/widgets/chat_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/document_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/members_screen.dart';
import 'package:inovact/features/teams/presentation/widgets/request_screen.dart';

class TeamDetailsScreen extends HookWidget {
  final Team team;
  const TeamDetailsScreen({
    super.key,
    required this.team,
  });

  @override
  Widget build(BuildContext context) {
    final tabController = useTabController(initialLength: 4);

    return BlocBuilder<ProfileCubit, ProfileState>(builder: (context, state) {
      bool isAdmin = state.profileData!['id'] == team.adminId;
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
                                  image: NetworkImage(team.avatar),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    team.name,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    team.description.isEmpty
                                        ? 'No description'
                                        : team.description,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Container(
                          height: 25,
                          decoration: BoxDecoration(
                            color: const Color(0xFF33A837),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6.0,
                            vertical: 1.0,
                          ),
                          child: DropdownButton<String>(
                            value: 'ideation',
                            alignment: AlignmentDirectional.center,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                            icon: const Icon(
                              Icons.arrow_drop_down,
                              color: Colors.white,
                            ),
                            underline: Container(),
                            dropdownColor: const Color(0xFF33A837),
                            items: ["ideation", "development", "completed"]
                                .map((status) => DropdownMenuItem(
                                      value: status,
                                      child: Text(status),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              // Handle status change
                            },
                          ),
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
                    
                    ConnectionsTab(teamMember: team.teamMembers),
                    ChatsScreen(),
                    DocumentsScreen(
                        documents: team.teamDocuments, teamId: team.id),
                    isAdmin
                        ? RequestsTab(teamRequests: team.teamRequests)
                        : SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
