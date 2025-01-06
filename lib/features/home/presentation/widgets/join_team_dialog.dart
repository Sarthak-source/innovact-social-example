import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/constants/enums.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';

void showTeamRoleRequirementsDialog(BuildContext context,
    Map<String, dynamic> teamData, PostType type, int joinId) {
  showDialog(
    context: context,
    builder: (context) {
      log(teamData.toString());
      final roleRequirements =
          teamData['team_role_requirements'] as List<dynamic>? ?? [];
      int selectedIndex = -1;

      return StatefulBuilder(
        builder: (context, setState) {
          return BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                    10.0), // Set the radius for the corners
              ),
              insetPadding:
                  EdgeInsets.zero, // Removes default padding around the dialog
              child: Container(
                width: context.width * 0.90, // Full width
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: const Text(
                        "Join team as a...",
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 18),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 50, // Fixed height even for no data
                      child: roleRequirements.isEmpty
                          ? Center(
                              child: Text(
                                "No roles currently",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            )
                          : ListView.builder(
                              itemCount: roleRequirements.length,
                              itemBuilder: (context, index) {
                                final requirement = roleRequirements[index];
                                final roleName =
                                    requirement['role_name'] ?? 'Role';
                                final skills =
                                    (requirement['team_skill_requirements']
                                                as List<dynamic>?)
                                            ?.join(", ") ??
                                        'No skills listed';

                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedIndex = index;
                                    });
                                  },
                                  child: Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgIconWidget(
                                          assetName: selectedIndex == index
                                              ? 'assets/join_role.svg'
                                              : 'assets/yet_to_join_role.svg',
                                          filterColor: false,
                                          size: 35,
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: RichText(
                                            text: TextSpan(
                                              text: roleName,
                                              style: const TextStyle(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xFF545454)),
                                              children: [
                                                TextSpan(
                                                  text: " - $skills",
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          foregroundColor: Colors.white,
                          backgroundColor: AppColors
                              .appButtonColors, // Button background color
                        ),
                        onPressed: () {
                          if (selectedIndex != -1) {
                            final selectedRole =
                                roleRequirements[selectedIndex];

                            log("Selected Role: ${roleRequirements[selectedIndex]}");
                            context.read<HomeCubit>().joinTeam(
                                teamId: teamData['id'],
                                roleRequirementId: selectedRole['id'],
                                type: type,
                                joinId: joinId,
                                context: context,
                                );
                          }
                          Navigator.of(context).pop();
                        },
                        child: const Text("Request"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        },
      );
    },
  );
}
