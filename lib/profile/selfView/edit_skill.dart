import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EditSkill extends StatefulWidget {
  const EditSkill({super.key});

  @override
  State<EditSkill> createState() => _EditSkillState();
}

class _EditSkillState extends State<EditSkill> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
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
                      const Text(
                        'I am Expert in',
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 22),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'Mern stack, Figma, DaVinci, etc',
                            hintStyle: TextStyle(
                                color: Color(
                                    0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xffBDBDBD)),
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      SizedBox(height: 13),
                      Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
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
                                  "keyword", // Keyword text
                                ),
                              ),
                              Positioned(
                                top: -4,
                                right: -1,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 11,
                          ),
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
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
                                  "keyword", // Keyword text
                                ),
                              ),
                              Positioned(
                                top: -4,
                                right: -1,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 7,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'Intermediate in',
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 22),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'Mern stack, Figma, DaVinci, etc',
                            hintStyle: TextStyle(
                                color: Color(
                                    0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xffBDBDBD)),
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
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
                                  "keyword", // Keyword text
                                ),
                              ),
                              Positioned(
                                top: -4,
                                right: -1,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 7,
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Just Started Learning',
                        style: TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 22),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'Mern stack, Figma, DaVinci, etc',
                            hintStyle: TextStyle(
                                color: Color(
                                    0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xffBDBDBD)),
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Row(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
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
                                  "keyword", // Keyword text
                                ),
                              ),
                              Positioned(
                                top: -4,
                                right: -1,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 7,
                          ),
                        ],
                      ),
                      const SizedBox(height: 65),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            width: 115,
                            height: 36,
                            child: ElevatedButton(
                              onPressed: () {},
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
