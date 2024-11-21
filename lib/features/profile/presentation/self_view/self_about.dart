import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/core/models/user_model.dart';
import 'package:myapp/features/profile/presentation/self_view/edit_about.dart';
import 'package:myapp/features/profile/presentation/self_view/edit_interest.dart';
import 'package:myapp/features/profile/presentation/self_view/edit_skill.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatefulWidget {
  final UserModel user;
  AboutScreen({required this.user});
  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url); // Convert string to Uri

    if (await canLaunchUrl(uri)) {
      // Check if the URL can be launched
      await launchUrl(uri); // Launch the URL
    } else {
      throw 'Could not launch $url'; // If the URL cannot be launched
    }
  }

  @override
  Widget build(BuildContext context) {
    UserModel user = widget.user;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'About me',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                height: 35,
                width: 32,
                // margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle),
                child: IconButton(
                  icon: Icon(
                    size: 18,
                    Icons.edit_outlined,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EditAboutMe(
                                user: user,
                              )),
                    ).then((updatedUser) {
                      if (updatedUser != null) {
                        setState(() {
                          user =
                              updatedUser; // Update parent screen's user data
                        });
                      }
                    });
                  },
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                height: 35,
                width: 32,
                margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle),
                child: IconButton(
                  icon: SvgPicture.asset(
                    "assets/profileIcons/git_logo.svg",
                  ),
                  onPressed: () {
                    _launchURL('https://github.com/');
                  }, // Placeholder for notification action
                ),
              ),
              Container(
                height: 35,
                width: 32,
                margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle),
                child: IconButton(
                  icon: SvgPicture.asset(
                    "assets/profileIcons/linkedin_logo.svg",
                  ),
                  onPressed: () {
                    _launchURL('https://www.linkedin.com/');
                  }, // Placeholder for notification action
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            user.bio,
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff545454),
                fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 10),
          const SizedBox(height: 7),
          Row(
            children: [
              SvgPicture.asset(
                "assets/profileIcons/edu_logo.svg",
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                user.university,
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xff545454),
                    fontWeight: FontWeight.w300),
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            children: [
              SvgPicture.asset(
                "assets/profileIcons/loc_logo.svg",
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                'Kolkata, India',
                style: TextStyle(
                    fontSize: 14,
                    color: Color(0xff545454),
                    fontWeight: FontWeight.w300),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Skills',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                height: 35,
                width: 32,
                // margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle),
                child: IconButton(
                  icon: Icon(
                    size: 18,
                    Icons.edit_outlined,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EditSkill(
                                user: user,
                              )),
                    ).then((updatedUser) {
                      if (updatedUser != null) {
                        setState(() {
                          user =
                              updatedUser; // Update parent screen's user data
                        });
                      }
                    });
                  },
                ),
              ),
            ],
          ),
          _buildSkillSections(user.userSkills),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Area of Interest',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                height: 35,
                width: 32,
                // margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
                decoration: BoxDecoration(
                    color: const Color.fromRGBO(242, 242, 242, 1),
                    shape: BoxShape.circle),
                child: IconButton(
                  icon: Icon(
                    size: 18,
                    Icons.edit_outlined,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => EditInterest(
                                user: user,
                              )),
                    ).then((updatedUser) {
                      if (updatedUser != null) {
                        setState(() {
                          user =
                              updatedUser; // Update parent screen's user data
                        });
                      }
                    });
                  },
                ),
              ),
            ],
          ),
          _buildInterest(widget.user.userInterests
              .map((interest) => interest.interest)
              .toList()),
        ],
      ),
    );
  }

  Widget _buildSkillLevel(String level, List<String> skills, double progress) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          level,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Container(
          height: 5,
          margin: EdgeInsets.fromLTRB(0, 0, 35, 0),
          child: LinearProgressIndicator(
            value: progress,
            borderRadius: BorderRadius.circular(8),
            color: Color(0xff3E8BFF),
            backgroundColor: Color(0xffD4E5FF),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8.0,
          runSpacing: 5,
          children: skills
              .map(
                (skill) => Container(
                  padding: const EdgeInsets.fromLTRB(
                      11, 2, 11, 2), // Padding for the chip
                  margin: const EdgeInsets.all(2.5), // Margin around the chip
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: const Color.fromRGBO(
                            156, 156, 156, 1)), // Border color
                    color: const Color.fromRGBO(
                        248, 248, 248, 1), // Background color for chip
                    borderRadius: BorderRadius.circular(20), // Rounded corners
                  ),
                  child: Text(
                    skill
                        .split(' ')
                        .map((word) =>
                            word[0].toUpperCase() +
                            word.substring(1).toLowerCase())
                        .join(' '),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSkillSections(List<Skill> skills) {
    // Group skills by level
    Map<String, List<String>> skillsByLevel = {};
    for (var skill in skills) {
      skillsByLevel.putIfAbsent(skill.level, () => []).add(skill.skill);
    }

    // Map skill levels to progress values
    Map<String, double> levelProgressMap = {
      "Proficient": 0.8,
      "Intermediate": 0.5,
      "Beginner": 0.3,
    };

    return Column(
      children: skillsByLevel.entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20.0), // Add space here
          child: _buildSkillLevel(
            entry.key,
            entry.value,
            levelProgressMap[entry.key] ?? 0.0,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInterest(List<String> interests) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8.0,
          children: interests.map(
            (interest) {
              // Ensure the interest is not empty or only whitespace
              if (interest.trim().isEmpty) {
                return Container(); // Return an empty container if the string is empty
              }

              // Capitalize each word in the interest
              return Container(
                padding: const EdgeInsets.fromLTRB(11, 2, 11, 2),
                margin: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  border:
                      Border.all(color: const Color.fromRGBO(156, 156, 156, 1)),
                  color: const Color.fromRGBO(248, 248, 248, 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  interest
                      .split(' ') // Split the interest into words
                      .map((word) => word.isNotEmpty
                          ? word[0].toUpperCase() +
                              word
                                  .substring(1)
                                  .toLowerCase() // Capitalize each word
                          : '') // Handle empty words
                      .join(' '), // Join words back into a string
                  style: TextStyle(color: Colors.black),
                ),
              );
            },
          ).toList(),
        ),
      ],
    );
  }
}
