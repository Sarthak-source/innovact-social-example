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
              style: TextStyle(color: Colors.black, fontSize: 32),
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
                    margin: const EdgeInsets.fromLTRB(0, 10, 5, 5),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(242, 242, 242, 1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        "assets/profileIcons/share.svg",
                      ),
                      onPressed: () => {} // Placeholder for notification action
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 10, 10, 5),
                    decoration: BoxDecoration(
                        color: const Color.fromRGBO(242, 242, 242, 1),
                        shape: BoxShape.circle),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        "assets/profileIcons/settings.svg",
                      ),
                      onPressed: () => {}, // Placeholder for notification action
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

                  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: SvgPicture.asset(
                        'assets/back_icon.svg', // Replace with your SVG path
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Text(
                  'I am Expert in',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Mern stack, Figma, DaVinci, etc',
                      hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffBDBDBD)),
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
                Stack(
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
                          "assets/profileIcons/linkedin_logo.svg",
                        ),
                        onPressed: () {}, // Placeholder for notification action
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: GestureDetector(
                        onTap: () => {},
                        child: Icon(
                          Icons.cancel,
                          color: Colors.red,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Intermediate in',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Mern stack, Figma, DaVinci, etc',
                      hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffBDBDBD)),
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
               Row(
                      children: [
                        Stack(
                          children: [
                            ChoiceChip(
                              selected: false,
                              backgroundColor:
                                  Colors.white, // Set background color to white
                              padding: EdgeInsets.symmetric(horizontal: 0),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(
                                  color:
                                      Color(0xff9C9C9C), // Set border color to red
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              showCheckmark: false,
                              label: Text("Interest"),
                              labelStyle: TextStyle(
                                color: Colors.black, // Set text color to black
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => {},
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                  size: 21,
                                ),
                              ),
                            ),
                          ],
                        ),
                       Stack(
                      children: [
                        ChoiceChip(
                          selected: false,
                          backgroundColor:
                              Colors.white, // Set background color to white
                          padding: EdgeInsets.symmetric(horizontal: 0),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color:
                                  Color(0xff9C9C9C), // Set border color to red
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          showCheckmark: false,
                          label: Text("Interest"),
                          labelStyle: TextStyle(
                            color: Colors.black, // Set text color to black
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => {},
                            child: Icon(
                              Icons.cancel,
                              color: Colors.red,
                              size: 21,
                            ),
                          ),
                        ),
                      ],
                    ),
                 ],
                    ),
                   
                const SizedBox(height: 16),
                const Text(
                  'Just Started Learning',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Mern stack, Figma, DaVinci, etc',
                      hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffBDBDBD)),
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
                Row(
                      children: [
                        Stack(
                          children: [
                            ChoiceChip(
                              selected: false,
                              backgroundColor:
                                  Colors.white, // Set background color to white
                              padding: EdgeInsets.symmetric(horizontal: 0),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(
                                  color:
                                      Color(0xff9C9C9C), // Set border color to red
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              showCheckmark: false,
                              label: Text("Interest"),
                              labelStyle: TextStyle(
                                color: Colors.black, // Set text color to black
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () => {},
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.red,
                                  size: 21,
                                ),
                              ),
                            ),
                          ],
                        ),
                       Stack(
                      children: [
                        ChoiceChip(
                          selected: false,
                          backgroundColor:
                              Colors.white, // Set background color to white
                          padding: EdgeInsets.symmetric(horizontal: 0),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color:
                                  Color(0xff9C9C9C), // Set border color to red
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          showCheckmark: false,
                          label: Text("Interest"),
                          labelStyle: TextStyle(
                            color: Colors.black, // Set text color to black
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => {},
                            child: Icon(
                              Icons.cancel,
                              color: Colors.red,
                              size: 21,
                            ),
                          ),
                        ),
                      ],
                    ),
                 ],
                    ),
                 
                const SizedBox(height: 24),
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
    );
  }
}
