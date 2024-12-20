import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/icon_toggle_switch.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class PostStepThree extends HookWidget {
  const PostStepThree({super.key});

  @override
  Widget build(BuildContext context) {
    //final skills = useState<List<String>>(['IOS developer', 'Flutter']);
    final skillController = useTextEditingController();
    //final isTeamMemberEnabled = useState<bool>(true);
    //final isMentorEnabled = useState<bool>(true);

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
          child: Column(
            children: [
              Expanded(
                child: PostContainer(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 5, left: 5, top: 10),
                    child: SizedBox(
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
                                  context
                                      .read<PostBloc>()
                                      .add(UpdateStepEvent(2));
                                  context
                                      .read<PostBloc>()
                                      .add(UpdateNumberOfStepEvent(2));
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Hero(
                            tag: 'step',
                            child: ProgressIndicatorWidget(
                              currentStep: state.currentStep,
                              numberOfSteps: state.numberOfSteps,
                            ),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Team member',
                                        style: TextStyle(fontSize: 16)),
                                    SwitchWithIcon(
                                      activeColor: Color(0xFF00A946),
                                      value: state.lookingForMembers,
                                      activeIcon: Icon(Icons.check),
                                      inactiveIcon: Icon(Icons.close),
                                      onToggle: (value) {
                                        //isTeamMemberEnabled.value = value;

                                        context.read<PostBloc>().add(
                                            UpdateLookingForTeamEvent(value));
                                      },
                                    ),
                                  ],
                                ),

                                //CustomToggleSwitch(),

                                if (state.lookingForMembers) ...[
                                  Row(
                                    children: [
                                      SvgIconWidget(
                                          assetName: 'assets/edit_text.svg',
                                          filterColor: false),
                                      SizedBox(width: 15),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Chief Technical Officer',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18),
                                          ),
                                          SizedBox(height: 5),
                                          Wrap(
                                            spacing: 8.0,
                                            children: state.teamSkills
                                                .map((skill) =>
                                                    BuildKeywordChip(
                                                      keyword: skill,
                                                      onDelete: () {
                                                        List<String>
                                                            newTeamSkills =
                                                            List.from(state
                                                                .teamSkills)
                                                              ..remove(skill);

                                                        context.read<PostBloc>().add(
                                                            UpdateTeamSkillsEvent(
                                                                newTeamSkills));
                                                      },
                                                    ))
                                                .toList(),
                                          ),
                                        ],
                                      ),
                                    ],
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Mentor',
                                        style: TextStyle(fontSize: 16)),
                                    SwitchWithIcon(
                                      activeColor: Color(0xFF00A946),
                                      value: state.lookingForMentors,
                                      activeIcon: Icon(Icons.check),
                                      inactiveIcon: Icon(Icons.close),
                                      onToggle: (value) {
                                        context.read<PostBloc>().add(
                                            UpdateLookingForMentorEvent(value));
                                      },
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                if (state.lookingForMentors) ...[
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
                                          state.mentorSkills.length < 3) {
                                        List<String> newMentorSkills =
                                            List.from(state.mentorSkills)
                                              ..add(value);

                                        context.read<PostBloc>().add(
                                            UpdateMentorSkillsEvent(
                                                newMentorSkills));
                                        skillController.clear();
                                      }
                                    },
                                  ),
                                  SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8.0,
                                    children: state.mentorSkills
                                        .map((skill) => BuildKeywordChip(
                                              keyword: skill,
                                              onDelete: () {
                                                List<String> newMentorSkills =
                                                    List.from(
                                                        state.mentorSkills)
                                                      ..remove(skill);

                                                context.read<PostBloc>().add(
                                                    UpdateMentorSkillsEvent(
                                                        newMentorSkills));
                                              },
                                            ))
                                        .toList(),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Hero(
                tag: 'next',
                child: BottomPart(
                  offstage: true,
                  onPressed: () {
                    Navigator.pushNamed(context, '/confirmation');
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
