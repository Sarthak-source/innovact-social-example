import 'package:flutter/material.dart';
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
                margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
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
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.coffee, color: Colors.grey),
              SizedBox(width: 10),
              Icon(Icons.linked_camera, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium...',
            style: TextStyle(fontSize: 14, color: Color(0xff545454)),
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Icon(Icons.school, color: Colors.grey),
              SizedBox(width: 8),
              Text('Btech, CSE, 2025'),
            ],
          ),
          const Row(
            children: [
              Icon(Icons.location_on, color: Colors.grey),
              SizedBox(width: 8),
              Text('Kolkata, India'),
            ],
          ),
          const SizedBox(height: 20),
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
                margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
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
          _buildSkillLevel('Just started', ['Cloudflare', 'NLP'], 0.2),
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
                margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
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
          const SizedBox(height: 10),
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
        LinearProgressIndicator(
          value: progress,
          color: Colors.blue,
          backgroundColor: Colors.blue[100],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8.0,
          children: skills
              .map((skill) => Chip(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          50), // Same border radius as Container
                    ),
                    label: Text(skill,style: TextStyle(fontSize: 14),),
                    backgroundColor: const Color(0xffF8F8F8),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildInterest(List<String> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Wrap(
          spacing: 8.0,
          children: skills
              .map((skill) => Chip(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          50), // Same border radius as Container
                    ),
                    label: Text(skill),
                    backgroundColor: const Color(0xffF8F8F8),
                  ))
              .toList(),
        ),
      ],
    );
  }
}
