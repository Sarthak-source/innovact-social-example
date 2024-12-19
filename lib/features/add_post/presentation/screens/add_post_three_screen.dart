import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/icon_toggle_switch.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class PostStepThree extends HookWidget {
  const PostStepThree({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = useState<List<String>>(['IOS developer', 'Flutter']);
    final skillController = useTextEditingController();
    final isTeamMemberEnabled = useState<bool>(true);
    final isMentorEnabled = useState<bool>(true);

    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      return Scaffold(
        backgroundColor: Color(0xFFF4F4F4),
        appBar: AppBar(
          title: Text('Post'),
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
                  Row(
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
                            // Team Member Section
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Team member',
                                    style: TextStyle(fontSize: 16)),
                                SwitchWithIcon(
                                  activeColor: Color(0xFF00A946),
                                  value: isTeamMemberEnabled.value,
                                  activeIcon: Icon(Icons.check),
                                  inactiveIcon: Icon(Icons.close),
                                  onToggle: (value) {
                                    isTeamMemberEnabled.value = value;
                                  },
                                ),
                              ],
                            ),

                            //CustomToggleSwitch(),

                            if (isTeamMemberEnabled.value) ...[
                              ListTile(
                                leading: Icon(Icons.edit, color: Colors.red),
                                title: Text(
                                  'Chief Technical Officer',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                ),
                                subtitle: Wrap(
                                  spacing: 8.0,
                                  children: skills.value
                                      .map((skill) => BuildKeywordChip(
                                            keyword: skill,
                                            onDelete: () {
                                              skills.value =
                                                  List.from(skills.value)
                                                    ..remove(skill);
                                            },
                                          ))
                                      .toList(),
                                ),
                              ),
                            ],
                            TextField(
                              decoration: const InputDecoration(
                                hintText: "Enter another role",
                                border: InputBorder.none,
                              ),
                              maxLength: 100,
                              onChanged: (value) {
                                // context
                                //     .read<PostBloc>()
                                //     .add(UpdateTitleEvent(value));
                              },
                            ),

                            // Mentor Section

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Mentor', style: TextStyle(fontSize: 16)),
                                SwitchWithIcon(
                                  activeColor: Color(0xFF00A946),
                                  value: isMentorEnabled.value,
                                  activeIcon: Icon(Icons.check),
                                  inactiveIcon: Icon(Icons.close),
                                  onToggle: (value) {
                                    isMentorEnabled.value = value;
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            if (isMentorEnabled.value) ...[
                              TextField(
                                controller: skillController,
                                decoration: InputDecoration(
                                  hintText: 'Add upto 3 skills',
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: 10.0, horizontal: 10),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        8.0), // Adjust the radius as needed
                                    borderSide: BorderSide(
                                      color: Color(0xFFABABAB),
                                      width: 1.5,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                        8.0), // Same radius for focused border
                                    borderSide: BorderSide(
                                      color: Color(0xFFABABAB),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                                onSubmitted: (value) {
                                  if (value.isNotEmpty &&
                                      skills.value.length < 3) {
                                    skills.value = List.from(skills.value)
                                      ..add(value);
                                    skillController.clear();
                                  }
                                },
                              ),
                              SizedBox(height: 10),
                              Wrap(
                                spacing: 8.0,
                                children: skills.value
                                    .map((skill) => BuildKeywordChip(
                                          keyword: skill,
                                          onDelete: () {
                                            skills.value =
                                                List.from(skills.value)
                                                  ..remove(skill);
                                          },
                                        ))
                                    .toList(),
                              ),
                            ],
                          ])),

                  Spacer(),

                  // Post Button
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
}
