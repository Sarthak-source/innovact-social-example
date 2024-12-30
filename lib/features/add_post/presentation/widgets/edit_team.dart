import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/features/add_post/domain/entities/team_roles.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class EditTeam extends HookWidget {
  const EditTeam({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //TODO : SHOW POST AT APPRATE POLACES
    final editTeam = useState(false);
    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final maxHeight = constraints.maxHeight;
          return SizedBox(
            height: (state.teamRoleList.length * 105)
                    .clamp(0, maxHeight)
                    .toDouble() +
                (editTeam.value ? 100 : 0),
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.teamRoleList.length,
              itemBuilder: (context, index) {
                TeamRoles teamRole = state.teamRoleList[index];
                return Padding(
                  key: Key(teamRole.id!.toString()),
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    children: [
                      // Role Editing Icon and Name/Field
                      teamRole.edit ?? false
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    SvgIconWidget(
                                      onTap: () {
                                        editTeam.value = true;

                                        context
                                            .read<PostBloc>()
                                            .add(ToggleEditEvent(teamRole.id!));
                                      },
                                      assetName: 'assets/edit_text.svg',
                                      filterColor: false,
                                    ),

                                    SizedBox(height: 25)

                                    //Spacer(),
                                  ],
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      teamRole.roleName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    teamRole.edit ?? false
                                        ? tags(teamRole)
                                        : SizedBox.shrink(),
                                  ],
                                )
                              ],
                            )
                          : TextField(
                              controller: context
                                  .read<PostBloc>()
                                  .oldTeamTitleController,
                              decoration: const InputDecoration(
                                hintText: "Enter role name",
                                hintStyle: TextStyle(
                                    fontSize: 24,
                                    color: Color(0xFFBDBDBD),
                                    fontWeight: FontWeight.w500),
                                border: InputBorder.none,
                              ),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                              onSubmitted: (value) {
                                context.read<PostBloc>().add(
                                    TeamTitleEditEvent(teamRole.id!, value));

                                // BlocProvider.of<PostBloc>(context)
                                //     .add(ToggleEditEvent(teamRole.id!));

                                editTeam.value = false;
                              },
                            ),

                      const SizedBox(height: 10),
                      // Skills Section
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          teamRole.edit ?? false
                              ? SizedBox.shrink()
                              : TextField(
                                  controller: context
                                      .read<PostBloc>()
                                      .oldTeamSkillController,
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
                                  onSubmitted: (v) {
                                    context
                                        .read<PostBloc>()
                                        .editTeamFunction(v, teamRole, context);
                                  }),
                          const SizedBox(height: 15),
                          teamRole.edit ?? false
                              ? SizedBox.shrink()
                              : tags(teamRole),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      );
    });
  }

  Wrap tags(TeamRoles teamRole) {
    return Wrap(
      spacing: 8.0,
      children: teamRole.teamRoleRequirements
              ?.map(
                (skill) => BuildKeywordChip(
                  keyword: skill,
                  onDelete: () {
                    // List<String> updatedSkills =
                    //     List.from(teamRole
                    //             .teamRoleRequirements ??
                    //         [])
                    //       ..remove(skill);
                    // Dispatch event to update the role requirements
                  },
                ),
              )
              .toList() ??
          [const Text('No requirements')],
    );
  }
}
