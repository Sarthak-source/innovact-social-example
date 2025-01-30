import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/home/domain/entities/team.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_state.dart';
import 'package:inovact/features/teams/presentation/screens/team_details_screen.dart';

class JoinTeamButton extends StatelessWidget {
  const JoinTeamButton({
    super.key,
    required this.teamId,
    required this.teamRequests,
    required this.teamList,
    required this.type,
    required this.postedBy,
  });

  final int? teamId;
  final List<int>? teamRequests;
  final List<User>? teamList;
  final PostType? type;
  final String? postedBy;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        //TODO: VIEW TEAM NAVIGATION
        Map<String, dynamic>? profileData = state.profileData;
        final userId = profileData?['id'];
        final userRole = profileData?['role']; // Retrieve user role
        final JoinTeamButtonState buttonState = _determineButtonState(userId);

        return BlocBuilder<HomeCubit, HomeState>(
          builder: (context, homeState) {
            if (!_shouldShowJoinButton(userRole, postedBy)) {
              return const SizedBox.shrink(); // Hide button if not applicable
            }

            return BlocBuilder<TeamsCubit, TeamsState>(
                builder: (context, state) {
              return Row(
                children: [
                  TextButton(
                    onPressed: () {
                      switch (buttonState) {
                        case JoinTeamButtonState.inTeam:
                          //Navigate to the team's details or members page
                          context.read<TeamsCubit>().fetchOneTeams(teamId!);

                          // Optionally, navigate to the team screen after data is loaded
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  BlocBuilder<TeamsCubit, TeamsState>(
                                builder: (context, teamState) {
                                  if (teamState.isLoading) {
                                    return const Center(
                                        child: CircularProgressIndicator());
                                  } else if (teamState.error != null) {
                                    return Text('error');
                                  } else {
                                    context
                                        .read<TeamsCubit>()
                                        .fetchTeamMembers(teamState.team!.id);
                                    return TeamDetailsScreen(
                                      isIdea:
                                          teamState.team!.projects.isNotEmpty
                                              ? false
                                              : true,
                                    );
                                  }
                                },
                              ),
                            ),
                          );
                          break;

                        case JoinTeamButtonState.requested:
                          // Notify that a request is already pending
                          showSnackbar('Request already sent', context);
                          break;
                        case JoinTeamButtonState.joinable:
                          // Request to join the team
                          context
                              .read<HomeCubit>()
                              .getTeam(teamId!, context, type!, userId);
                          break;
                      }
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: _getButtonColor(buttonState),
                    ),
                    child: Center(
                      child: Container(
                        height: 25,
                        width: context.width / 3.5,
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgIconWidget(
                              assetName: _getButtonIcon(buttonState),
                              color: Colors.white,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _getButtonText(buttonState),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            });
          },
        );
      },
    );
  }

  // Determine whether to show the "Join Team" button based on roles
  bool _shouldShowJoinButton(String? userRole, String? targetRole) {
    if (userRole == null || targetRole == null) return false;

    switch (userRole.toLowerCase()) {
      case 'student':
        return targetRole == 'student' ||
            targetRole == 'entrepreneur' ||
            targetRole == 'mentor';
      case 'entrepreneur':
        return targetRole == 'student' ||
            targetRole == 'entrepreneur' ||
            targetRole == 'mentor';
      case 'mentor':
        return targetRole == 'student' ||
            targetRole == 'entrepreneur' ||
            targetRole == 'mentor';
      default:
        return false;
    }
  }

  // Helper to determine button state
  JoinTeamButtonState _determineButtonState(int? userId) {
    if (userId != null) {
      if (teamList?.any((user) => user.id == userId) == true) {
        return JoinTeamButtonState.inTeam;
      } else if (teamRequests?.contains(userId) == true) {
        return JoinTeamButtonState.requested;
      }
    }
    return JoinTeamButtonState.joinable;
  }

  // Helper to get button text
  String _getButtonText(JoinTeamButtonState state) {
    switch (state) {
      case JoinTeamButtonState.inTeam:
        return 'View Team';
      case JoinTeamButtonState.requested:
        return 'Requested';
      case JoinTeamButtonState.joinable:
        return 'Join Team';
    }
  }

  // Helper to get button icon
  String _getButtonIcon(JoinTeamButtonState state) {
    switch (state) {
      case JoinTeamButtonState.inTeam:
        return 'assets/view_team.svg';
      case JoinTeamButtonState.requested:
        return 'assets/requested.svg';
      case JoinTeamButtonState.joinable:
        return 'assets/join_arrow.svg';
    }
  }

  // Helper to get button color
  Color _getButtonColor(JoinTeamButtonState state) {
    switch (state) {
      case JoinTeamButtonState.inTeam:
        return AppColors.appButtonColors;
      case JoinTeamButtonState.requested:
        return const Color(0xFF797C7B);
      case JoinTeamButtonState.joinable:
        return AppColors.appButtonColors;
    }
  }
}
