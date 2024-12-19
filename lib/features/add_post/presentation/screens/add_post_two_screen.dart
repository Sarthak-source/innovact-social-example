import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/icon_toggle_switch.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class PostStepTwo extends HookWidget {
  const PostStepTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedStatus = useState("In progress");

    return BlocBuilder<PostBloc, PostState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF4F4F4),
          appBar: AppBar(
            title: const Text("Post"),
            centerTitle: false,
            leadingWidth: 10,
            leading: const SizedBox.shrink(),
            elevation: 0,
            backgroundColor: const Color(0xFFF4F4F4),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                PostContainer(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 5, left: 5, top: 10),
                    child: SizedBox(
                      height: context.height * 0.72,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Keywords Input Section
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chevron_left, size: 28),
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ProgressIndicatorWidget(
                            currentStep: state.currentStep,
                            numberOfSteps: state.numberOfSteps,
                          ),
                          const SizedBox(height: 10),

                          Padding(
                            padding: const EdgeInsets.only(left: 22),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Text(
                                  "Add keywords",
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 22),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextField(
                                    controller: context
                                        .read<PostBloc>()
                                        .skillsController,
                                    decoration: InputDecoration(
                                      hintText:
                                          "Mern stack, Figma, DaVinci, etc",
                                      hintStyle: TextStyle(
                                        color: Color(0xFFABABAB),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              vertical: 10.0, horizontal: 10),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFABABAB),
                                          width: 1.5,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                        borderSide: const BorderSide(
                                          color: Color(0xFFABABAB),
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                    onSubmitted: (v) {
                                      context.read<PostBloc>().addKeyword(v);
                                      context
                                          .read<PostBloc>()
                                          .skillsController
                                          .clear();
                                    }),
                                const SizedBox(height: 12),

                                Wrap(
                                  spacing: 8.0,
                                  children: state.keywords
                                      .map(
                                        (keyword) => BuildKeywordChip(
                                          onDelete: state.keywords.length != 5
                                              ? () => context
                                                  .read<PostBloc>()
                                                  .removeKeyword(keyword)
                                              : null,
                                          keyword: keyword,
                                        ),
                                      )
                                      .toList(),
                                ),

                                const SizedBox(height: 8),

                                Offstage(
                                  offstage: state.keywords.isEmpty,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Project status",
                                        style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 10),
                                // Other UI elements
                                Offstage(
                                  offstage: state.keywords.isEmpty,
                                  child: Column(
                                    children: [
                                      buildStatusCard(
                                        title: "Completed",
                                        color: Color(
                                            0xFF8AFFC8), // Replaced with your color
                                        icon: Icons.check_circle_outline,
                                        isSelected:
                                            selectedStatus.value == "Completed",
                                        onTap: () {
                                          selectedStatus.value = "Completed";
                                          context.read<PostBloc>().add(
                                              UpdateStatusEvent("Completed"));
                                        },
                                      ),
                                      buildStatusCard(
                                        title: "Just started",
                                        color: Color(
                                            0xFFFFDA8A), // Replaced with your color
                                        icon: Icons.extension,
                                        isSelected: selectedStatus.value ==
                                            "Just started",
                                        onTap: () {
                                          selectedStatus.value = "Just started";
                                          context.read<PostBloc>().add(
                                              UpdateStatusEvent(
                                                  "Just started"));
                                        },
                                      ),
                                      buildStatusCard(
                                        title: "In progress",
                                        color: Color(
                                            0xFFA6AAFF), // Replaced with your color
                                        icon: Icons.rocket_launch,
                                        isSelected: selectedStatus.value ==
                                            "In progress",
                                        onTap: () {
                                          selectedStatus.value = "In progress";
                                          context.read<PostBloc>().add(
                                              UpdateStatusEvent("In progress"));
                                        },
                                      ),
                                      buildStatusCard(
                                        title: "Near completion",
                                        color: Color(
                                            0xFFFF94DF), // Replaced with your color
                                        icon: Icons.local_fire_department,
                                        isSelected: selectedStatus.value ==
                                            "Near completion",
                                        onTap: () {
                                          selectedStatus.value =
                                              "Near completion";
                                          context.read<PostBloc>().add(
                                              UpdateStatusEvent(
                                                  "Near completion"));
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Offstage(
                                  offstage: (state.keywords.isEmpty),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const Text(
                                        "Looking for a team?",
                                        style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Offstage(
                                  offstage: state.keywords.isEmpty,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        "Yes, I look for...",
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF656565)),
                                      ),
                                      SwitchWithIcon(
                                        activeColor: Color(0xFF00A946),
                                        value: state.lookingForMembers,
                                        activeIcon: Icon(Icons.check),
                                        inactiveIcon: Icon(Icons.close),
                                        onToggle: (value) {
                                          log('message $value');
                                          context.read<PostBloc>().add(
                                              UpdateLookingForTeamEvent(
                                                  value));
                                        },
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 15),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Bottom Part Navigation
                BottomPart(
                  offstage: true,
                  onPressed: () {
                    Navigator.pushNamed(context, '/post-step-three');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget buildStatusCard({
    required String title,
    required Color color,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? Border.all(color: Colors.blueAccent, width: 2)
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 30, color: Colors.grey.shade800),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
