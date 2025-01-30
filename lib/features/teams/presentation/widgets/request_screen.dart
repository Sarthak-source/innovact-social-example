import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/teams/domain/entities/teams.dart';
import 'package:inovact/features/teams/presentation/controllers/teams_cubit.dart';

class RequestsTab extends StatelessWidget {
  final List<TeamRequest> teamRequests;
  final int teamId;
  const RequestsTab({super.key, required this.teamRequests,required this.teamId});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        removeTop: true,
        context: context,
        child: teamRequests.isEmpty
            ? Center(
                child: Text(
                  'No requests',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              )
            : ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) => Divider(
                  color: Colors.grey.shade300,
                  thickness: 1,
                ),
                itemCount: teamRequests.length,
                itemBuilder: (context, index) {
                  final teamRequest = teamRequests[index];

                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                          teamRequest.user.avatar), // Assuming 'avatar' exists
                    ),
                    title: Text(
                        '${teamRequest.user.firstName} ${teamRequest.user.lastName}'),
                    subtitle: Text(
                        teamRequest.requiredRole), // Display role of the user
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: SvgIconWidget(
                              assetName: 'assets/close.svg', size: 30),
                          onPressed: () {
                            context.read<TeamsCubit>().rejectJoinRequest(teamRequest.id,teamId);
                          },
                        ),
                        IconButton(
                          icon: SvgIconWidget(
                            assetName: 'assets/select.svg',
                            size: 40,
                            color: AppColors.appButtonColors,
                          ),
                          onPressed: () {
                            context.read<TeamsCubit>().acceptJoinRequest(teamRequest.id,teamId);
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
