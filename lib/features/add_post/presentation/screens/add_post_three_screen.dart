import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/icon_toggle_switch.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/core/utils/snackbar.dart';
import 'package:inovact/features/add_post/domain/entities/team_roles.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/bottom_part.dart';
import 'package:inovact/features/add_post/presentation/widgets/edit_team.dart';
import 'package:inovact/features/add_post/presentation/widgets/post_container.dart';
import 'package:inovact/features/add_post/presentation/widgets/progress_indicator.dart';

class PostStepThree extends HookWidget {
  const PostStepThree({super.key});

  @override
  Widget build(BuildContext context) {
    final editTitle = useState(false);
    final vacancy = useState(1);

    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      //TODO FIX font size and opacity, and enter role at first

      //TODO: Vacency should start from 1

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
                    child: SingleChildScrollView(
                      child: SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  icon:
                                      const Icon(Icons.chevron_left, size: 28),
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 22),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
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
                                        value: state.lookingForMembers ?? false,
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

                                  EditTeam(),

                                  //CustomToggleSwitch(),

                                  if (state.lookingForMembers ?? false) ...[
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            (state.teamRoleList.isNotEmpty &&
                                                    editTitle.value)
                                                ? Row(
                                                    children: [
                                                      SvgIconWidget(
                                                          onTap: () {
                                                            editTitle.value =
                                                                !editTitle
                                                                    .value;
                                                          },
                                                          assetName:
                                                              'assets/edit_text.svg',
                                                          filterColor: false),
                                                      Text(
                                                        state.teamRole,
                                                        style: TextStyle(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontSize: 18),
                                                      )
                                                    ],
                                                  )
                                                : SizedBox(
                                                    width:
                                                        context.width * 0.745,
                                                    child: TextField(
                                                      controller: context
                                                          .read<PostBloc>()
                                                          .newTeamTitleController,
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: (state
                                                                    .teamRoleList
                                                                    .isNotEmpty &&
                                                                editTitle.value)
                                                            ? "Enter a role"
                                                            : "Enter another role",
                                                        hintStyle: TextStyle(
                                                            fontSize: 24,
                                                            color: Color(
                                                                0xFFBDBDBD),
                                                            fontWeight:
                                                                FontWeight
                                                                    .w500),
                                                        border:
                                                            InputBorder.none,
                                                      ),
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 18,
                                                      ),
                                                      onChanged: (value) {
                                                        context
                                                            .read<PostBloc>()
                                                            .add(
                                                                UpdateTeamRoleEvent(
                                                                    value));
                                                      },
                                                    ),
                                                  ),
                                          ],
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            (state.teamRole == '')
                                                ? SizedBox.shrink()
                                                : TextField(
                                                    controller: context
                                                        .read<PostBloc>()
                                                        .newTeamSkillController,
                                                    decoration: InputDecoration(
                                                      hintText:
                                                          'Add upto 3 skills',
                                                      contentPadding:
                                                          EdgeInsets.symmetric(
                                                              vertical: 10.0,
                                                              horizontal: 10),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                8.0), // Adjust the radius as needed
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFABABAB),
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                8.0), // Same radius for focused border
                                                        borderSide: BorderSide(
                                                          color:
                                                              Color(0xFFABABAB),
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                    ),
                                                    onSubmitted: (value) {
                                                      if (value.isNotEmpty &&
                                                          state.teamSkills
                                                                  .length <
                                                              3) {
                                                        List<String>
                                                            newTeamSkills =
                                                            List.from(state
                                                                .teamSkills)
                                                              ..add(value);

                                                        context.read<PostBloc>().add(
                                                            UpdateTeamSkillsEvent(
                                                                newTeamSkills));

                                                        context
                                                            .read<PostBloc>()
                                                            .newTeamSkillController
                                                            .clear();

                                                        // context.read<PostBloc>().add(
                                                        //     UpdateTeamSkillsEvent(newTeamSkills));
                                                      }
                                                    },
                                                  ),
                                            const SizedBox(height: 10),
                                            state.teamSkills.isNotEmpty
                                                ? Wrap(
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
                                                                      ..remove(
                                                                          skill);

                                                                context
                                                                    .read<
                                                                        PostBloc>()
                                                                    .add(UpdateTeamSkillsEvent(
                                                                        newTeamSkills));
                                                              },
                                                            ))
                                                        .toList(),
                                                  )
                                                : SizedBox.shrink(),
                                          ],
                                        ),
                                      ],
                                    ),
                                    if (state.teamRole != '') ...[
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          // TextField for integer input
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              IconButton(
                                                  icon: Icon(Icons.remove),
                                                  onPressed: () {
                                                    if (vacancy.value > 1) {
                                                      vacancy.value--;
                                                      context
                                                          .read<PostBloc>()
                                                          .updateVacancyValue(
                                                              -1);
                                                    }
                                                  }),
                                              SizedBox(
                                                height:
                                                    30, // Keep the height the same
                                                width: 100,
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal:
                                                          5.0), // Removed vertical padding to prevent clipping
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        color: Color(
                                                            0xFFABABAB)), // Border color of the box
                                                    borderRadius: BorderRadius
                                                        .all(Radius.circular(
                                                            8.0)), // Rounded corners
                                                    color: Color(
                                                        0xFFEFEFEF), // Background color inside the box
                                                  ),
                                                  child: Align(
                                                    alignment: Alignment
                                                        .center, // Ensures the text is vertically centered
                                                    child: Text(
                                                      "Vacancy: ${vacancy.value.toString()}", // Display text inside the box (could be dynamic)
                                                      textAlign: TextAlign
                                                          .center, // Center the text horizontally
                                                      style: TextStyle(
                                                        color: Colors
                                                            .black, // Ensure text color contrasts with background
                                                        fontSize: 16,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              IconButton(
                                                  icon: Icon(Icons.add),
                                                  onPressed: () {
                                                    vacancy.value++;
                                                    context
                                                        .read<PostBloc>()
                                                        .updateVacancyValue(1);
                                                  }),
                                            ],
                                          ),
                                          // Spacing between TextField and button
                                          // Add Button
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              elevation: 0,
                                              //fixedSize:Size(75, 30),
                                              minimumSize: Size(95, 30),
                                              padding: EdgeInsets.zero,
                                              backgroundColor:
                                                  AppColors.appButtonColors,

                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                            ),
                                            onPressed: () {
                                              // Create a new TeamRole object
                                              final newTeamRole = TeamRoles(
                                                id: state.teamRoleList.length,
                                                roleName: context
                                                    .read<PostBloc>()
                                                    .newTeamTitleController
                                                    .text, // Replace this with user input
                                                teamRoleRequirements: state
                                                    .teamSkills, // Replace with user input
                                                edit:
                                                    true, // Set to true or false based on your requirements
                                              );

                                              // Add the new TeamRole to the state
                                              final updatedTeamRoles =
                                                  List<TeamRoles>.from(
                                                      state.teamRoleList)
                                                    ..add(newTeamRole);

                                              // Dispatch the event to update the state
                                              context.read<PostBloc>().add(
                                                  UpdateTeamRolesEvent(
                                                      updatedTeamRoles));

                                              context
                                                  .read<PostBloc>()
                                                  .add(UpdateTeamRoleEvent(''));

                                              context.read<PostBloc>().add(
                                                  UpdateTeamSkillsEvent([]));

                                              context
                                                  .read<PostBloc>()
                                                  .newTeamTitleController
                                                  .clear();

                                              context
                                                  .read<PostBloc>()
                                                  .newTeamSkillController
                                                  .clear();
                                            },
                                            child: const Text('Add'),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],

                                  // Mentor Section

                                  const SizedBox(height: 10),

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
                                              UpdateLookingForMentorEvent(
                                                  value));
                                        },
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10),
                                  if (state.lookingForMentors) ...[
                                    TextField(
                                      controller: context
                                          .read<PostBloc>()
                                          .mentorSkillController,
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
                                          context
                                              .read<PostBloc>()
                                              .mentorSkillController
                                              .clear();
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

                                                  context.read<PostBloc>().add(
                                                      UpdateTeamSkillsEvent(
                                                          []));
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
              ),
              Hero(
                tag: 'next',
                child: BottomPart(
                  offstage: true,
                  onPressed: () {
                    if (state.teamRoleList.isEmpty) {
                      // Show an error message for description using the custom showSnackbar function
                      showSnackbar('Team skills is required', context);
                      return; // Prevent navigation
                    }

                    if (state.mentorSkills.isEmpty && state.lookingForMentors) {
                      // Show an error message for description using the custom showSnackbar function
                      showSnackbar('Mentor skills is required', context);
                      return; // Prevent navigation
                    }

                    context.read<PostBloc>().add(UpdateStepEvent(2));
                    Navigator.pushNamed(context, '/confirmation');
                    context.read<PostBloc>().postContent(
                        context,
                        context
                            .read<PostBloc>()
                            .postTypeFromString(state.type ?? ''));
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
