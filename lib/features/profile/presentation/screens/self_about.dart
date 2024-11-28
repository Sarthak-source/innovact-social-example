import 'package:flutter/material.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/profile/presentation/screens/edit_about.dart';
import 'package:inovact/features/profile/presentation/screens/edit_interest.dart';
import 'package:inovact/features/profile/presentation/screens/edit_skill.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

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
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: SvgIconWidget(
                  assetName: 'assets/edit.svg',
                  //color: Colors.black,
                  size: 20,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditAboutMe()),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 38, // Ensures the container is a perfect circle
                height: 38,
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(242, 242, 242, 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: const SvgIconWidget(
                    assetName: 'assets/github.svg',
                    //color: Colors.black,
                    size: 22,
                  ),
                  onPressed: () {},
                  // Placeholder for notisettingsfication action
                ),
              ),
              SizedBox(width: 10),
              Container(
                width: 38, // Ensures the container is a perfect circle
                height: 38,
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(242, 242, 242, 1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: const SvgIconWidget(
                    assetName: 'assets/linkedin.svg',
                    //color: Colors.black,
                    size: 22,
                  ),
                  onPressed: () {},
                  // Placeholder for notisettingsfication action
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium...',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Column(
                children: [
                  SvgIconWidget(
                    assetName: 'assets/school.svg',
                    filterColor: false,
                    //color: Colors.black,
                    size: 20,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  SvgIconWidget(
                    assetName: 'assets/profile_location.svg',
                    filterColor: false,
                    //color: Colors.black,
                    size: 20,
                  ),
                ],
              ),
              SizedBox(
                width: 15,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Btech, CSE, 2025'),
                  SizedBox(
                    height: 15,
                  ),
                  Text('Kolkata, India'),
                ],
              )
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Skills',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: SvgIconWidget(
                  assetName: 'assets/edit.svg',
                  //color: Colors.black,
                  size: 20,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditSkill()),
                  );
                },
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
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: SvgIconWidget(
                  assetName: 'assets/edit.svg',
                  //color: Colors.black,
                  size: 20,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditInterest()),
                  );
                },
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
          minHeight: 6,
          value: progress,
          color: AppColors.appProgressColors,
          backgroundColor: Color(0xFFD4E5FF),
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8.0,
          children:
              skills.map((skill) => BuildKeywordChip(keyword: skill)).toList(),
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
          children:
              skills.map((skill) => BuildKeywordChip(keyword: skill)).toList(),
        ),
      ],
    );
  }
}
