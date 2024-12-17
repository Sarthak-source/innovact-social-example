import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class PostStepTwo extends StatefulWidget {
  const PostStepTwo({super.key});

  @override
  State<PostStepTwo> createState() => _PostStepTwoState();
}

class _PostStepTwoState extends State<PostStepTwo> {
  final TextEditingController mentorSkillsController = TextEditingController();
  List<String> keywords = [];
  bool isLookingForTeam = true;
  String selectedStatus = "In progress";

  void addKeyword(String keyword) {
    if (keyword.isNotEmpty && !keywords.contains(keyword)) {
      setState(() {
        keywords.add(keyword);
      });
    }
    mentorSkillsController.clear();
  }

  void removeKeyword(String keyword) {
    setState(() {
      keywords.remove(keyword);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      return Scaffold(
        backgroundColor: Color(0xFFF4F4F4),
        appBar: AppBar(
          title: const Text("Post"),
          centerTitle: false,
          leadingWidth: 10,
          leading: SizedBox.shrink(),
          elevation: 0,
          backgroundColor: Color(0xFFF4F4F4),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: PostContainer(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Keywords Input Section
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left, size: 28),
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const Text(
                        "Add keywords",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ProgressIndicatorWidget(
                    currentStep: state.currentStep,
                    numberOfSteps: state.numberOfSteps,
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        TextField(
                          controller: mentorSkillsController,
                          decoration: const InputDecoration(
                            hintText: "Mern stack, Figma, DaVinci, etc",
                            border: OutlineInputBorder(),
                          ),
                          onSubmitted: addKeyword,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8.0,
                          children: keywords
                              .map(
                                (keyword) => BuildKeywordChip(
                                  onDelete: () => removeKeyword(keyword),
                                  keyword: keyword,
                                ),
                              )
                              .toList(),
                        ),

                        const SizedBox(height: 10),
                        // Project Status Section
                        const Text(
                          "Project status",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 15),
                        Column(
                          children: [
                            _buildStatusCard(
                              title: "Completed",
                              color: Colors.green.shade100,
                              icon: Icons.check_circle_outline,
                            ),
                            _buildStatusCard(
                              title: "Just started",
                              color: Colors.amber.shade200,
                              icon: Icons.extension,
                            ),
                            _buildStatusCard(
                              title: "In progress",
                              color: Colors.blue.shade100,
                              icon: Icons.rocket_launch,
                            ),
                            _buildStatusCard(
                              title: "Near completion",
                              color: Colors.pink.shade100,
                              icon: Icons.local_fire_department,
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                        // Looking for a team? Toggle
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Looking for a team?",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            Switch(
                              value: isLookingForTeam,
                              onChanged: (value) {
                                setState(() {
                                  isLookingForTeam = value;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),
                  // Bottom Part Navigation
                  BottomPart(
                    offstage: true,
                    onPressed: () {
                      Navigator.pushNamed(context, '/confirmation');
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildStatusCard({
    required String title,
    required Color color,
    required IconData icon,
  }) {
    bool isSelected = title == selectedStatus;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedStatus = title;
        });
      },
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
