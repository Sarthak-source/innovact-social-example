import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/profile/selfView/edit_about.dart';
import 'package:myapp/profile/selfView/edit_interest.dart';
import 'package:myapp/profile/selfView/edit_skill.dart';

class AboutScreen extends StatefulWidget {
  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  @override
  Widget build(BuildContext context) {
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
                      MaterialPageRoute(builder: (context) => EditAboutMe()),
                    );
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
                  onPressed: () {}, // Placeholder for notification action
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
                  onPressed: () {}, // Placeholder for notification action
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremquaccusantium mque laudantium...',
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff545454),
                fontWeight: FontWeight.w300),
          ),
          const SizedBox(height: 10),
          Text(
            'Sed ut perspiciatis unde omnis iste natus error sit vatem accusantium doloremque laudantium...',
            style: TextStyle(
                fontSize: 14,
                color: Color(0xff545454),
                fontWeight: FontWeight.w300),
          ),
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
                'Btech, CSE, 2025',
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
                      MaterialPageRoute(builder: (context) => EditSkill()),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildSkillLevel('Advanced', ['NodeJS', 'MongoDB'], 0.8),
          const SizedBox(height: 10),
          _buildSkillLevel('Intermediate', ['Figma'], 0.5),
          const SizedBox(height: 10),
          _buildSkillLevel('Just started', ['Cloudflare', 'NLP'], 0.7),
          SizedBox(height: 15),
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
                      MaterialPageRoute(builder: (context) => EditInterest()),
                    );
                  },
                ),
              ),
            ],
          ),
          _buildInterest(['NodeJS', 'MongoDB']),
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
        const SizedBox(height: 10),
        Wrap(
          spacing: 8.0,
          children: skills
              .map((skill) => Container(
                              padding: const EdgeInsets.fromLTRB(
                                  11, 2, 11, 2), // Padding for the chip
                              margin: const EdgeInsets.all(
                                  2.5), // Margin around the chip
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromRGBO(
                                        156, 156, 156, 1)), // Border color
                                color: const Color.fromRGBO(248, 248, 248,
                                    1), // Background color for chip
                                borderRadius: BorderRadius.circular(
                                    20), // Rounded corners
                              ),
                              child: Text(
                                skill, // Keyword text
                              ),
                            ),)
              .toList(),
        ),
      ],
    );
  }

  Widget _buildInterest(List<String> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8.0,
          children: skills
              .map((skill) => Container(
                              padding: const EdgeInsets.fromLTRB(
                                  11, 2, 11, 2), // Padding for the chip
                              margin: const EdgeInsets.all(
                                  2.5), // Margin around the chip
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: const Color.fromRGBO(
                                        156, 156, 156, 1)), // Border color
                                color: const Color.fromRGBO(248, 248, 248,
                                    1), // Background color for chip
                                borderRadius: BorderRadius.circular(
                                    20), // Rounded corners
                              ),
                              child: Text(
                                skill, // Keyword text
                              ),
                            ),)
              .toList(),
        ),
      ],
    );
  }
}
