import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/core/models/user_model.dart';
import 'package:myapp/core/services/api_services/user_services.dart';

class EditSkill extends StatefulWidget {
  final UserModel user;
  const EditSkill({super.key, required this.user});

  @override
  State<EditSkill> createState() => _EditSkillState();
}

class _EditSkillState extends State<EditSkill> {
  late List<Skill> userSkills; // To hold the skills from UserModel
  late Map<String, List<Skill>>
      skillsByLevel; // To store the skills by their levels

  final TextEditingController proficientController = TextEditingController();
  final TextEditingController intermediateController = TextEditingController();
  final TextEditingController beginnerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize the skills list from the passed user model
    userSkills = widget.user.userSkills;

    // Now, map the skills by their level
    skillsByLevel = {};
    for (var skill in userSkills) {
      skillsByLevel
          .putIfAbsent(skill.level, () => [])
          .add(new Skill(id: skill.id, skill: skill.skill, level: skill.level));
    }
  }

  Set<Skill> deletedSkills =
      {}; // Track deleted skills for syncing with database

  void removeSkill(Skill skill, String level) {
    setState(() {
      // Remove from the respective level list
      skillsByLevel[level]?.remove(skill);

      // Remove from the flattened list
      userSkills
          .removeWhere((s) => s.skill == skill.skill && s.level == skill.level);

      // Add the skill to the deleted skills set for tracking
      deletedSkills.add(skill);
    });
  }

  void saveSkills() async {
    // Update user interests in the current state
    setState(() {
      // Flatten skillsByLevel and add them to userSkills, avoiding duplicates
      skillsByLevel.forEach((level, skills) {
        for (var skill in skills) {
          if (!userSkills
              .any((s) => s.skill == skill.skill && s.level == skill.level)) {
            userSkills.add(skill);
          }
        }
      });

      // Add all skills to widget.user.userSkills
      widget.user.userSkills = List.from(userSkills);
    });

    // Convert the entire user model to JSON format using toJson()
    Map<String, dynamic> userData = widget.user.toJson();

    // Call the updateUser function to update user data
    try {
      final response = await UserServices.updateUser(userData);

      if (response.statusCode == 200) {
        // Handle success (e.g., navigate back or show a success message)
        Navigator.pop(context, widget.user); // Pass updated user back
      } else {
        // Handle failure (e.g., show an error message)
        print('Failed to update user: ${response.body}');
      }
    } catch (e) {
      // Handle any errors (e.g., network error)
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.fromLTRB(12, 30, 12, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Profile',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 32,
                        fontWeight: FontWeight.w500),
                  ),
                  Container(
                    child: Row(
                      children: [
                        Container(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(0, 10, 5, 5),
                            child: Image.asset(
                              "assets/profileIcons/tempcoin.png",
                            ),
                          ),
                        ),
                        Container(
                          height: 35,
                          width: 32,
                          margin: const EdgeInsets.fromLTRB(0, 10, 5, 5),
                          decoration: BoxDecoration(
                              color: const Color.fromRGBO(242, 242, 242, 1),
                              shape: BoxShape.circle),
                          child: IconButton(
                              icon: SvgPicture.asset(
                                "assets/profileIcons/share.svg",
                              ),
                              onPressed: () =>
                                  {} // Placeholder for notification action
                              ),
                        ),
                        Container(
                          height: 35,
                          width: 32,
                          margin: const EdgeInsets.fromLTRB(0, 10, 10, 5),
                          decoration: BoxDecoration(
                              color: const Color.fromRGBO(242, 242, 242, 1),
                              shape: BoxShape.circle),
                          child: IconButton(
                            icon: SvgPicture.asset(
                              "assets/profileIcons/settings.svg",
                            ),
                            onPressed: () =>
                                {}, // Placeholder for notification action
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(12),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5), // Shadow color
                    spreadRadius: 1, // How much the shadow spreads
                    blurRadius: 5, // How blurry the shadow is
                    offset: Offset(0, 3), // Shadow position (x, y)
                  ),
                ],
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    width: 32,
                    child: IconButton(
                      icon: SvgPicture.asset(
                        "assets/profileIcons/back.svg",
                      ),
                      onPressed: () =>
                          Navigator.pop(context), // Placeholder for back action
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ...skillsByLevel.entries.map((entry) {
                          String level = entry
                              .key; // e.g., 'Proficient', 'Intermediate', etc.
                          List<Skill> skills = entry.value;

                          // Define a TextEditingController for each level
                          final controller = TextEditingController();

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                level, // Display the skill level
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 22,
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: controller,
                                textAlignVertical: TextAlignVertical(y: 0.35),
                                decoration: InputDecoration(
                                  hintText:
                                      'Add skills in which you are in $level level',
                                  hintStyle: TextStyle(
                                    color: Color(0xffBDBDBD),
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffBDBDBD)),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onSubmitted: (value) {
                                  if (value.isNotEmpty) {
                                    setState(() {
                                      // Add the skill to the respective level
                                      skillsByLevel.putIfAbsent(
                                          level, () => []);
                                      skillsByLevel[level]!.add(
                                        Skill(
                                          id: userSkills.length + 1,
                                          skill: value,
                                          level: level,
                                        ),
                                      );
                                      controller
                                          .clear(); // Clear the input field
                                    });
                                  }
                                },
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 9,
                                children: skills.map((skill) {
                                  return Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            11, 2, 11, 2),
                                        margin: const EdgeInsets.all(2.5),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: const Color.fromRGBO(
                                                156, 156, 156, 1),
                                          ),
                                          color: const Color.fromRGBO(
                                              248, 248, 248, 1),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          skill.skill
                                              .split(' ') // Split into words
                                              .map((word) => word.isNotEmpty
                                                  ? word[0].toUpperCase() +
                                                      word
                                                          .substring(1)
                                                          .toLowerCase() // Capitalize
                                                  : '') // Handle empty words
                                              .join(' '), // Rejoin words
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                      Positioned(
                                        top: -4,
                                        right: -1,
                                        child: GestureDetector(
                                          onTap: () => removeSkill(
                                              skill, level), // Remove skill
                                          child: SvgPicture.asset(
                                            "assets/profileIcons/cross.svg",
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 16),
                            ],
                          );
                        }).toList(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 115,
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () {
                                  saveSkills();
                                },
                                child: Text(
                                  'Save',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  backgroundColor: Color(0xff1070FF),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
