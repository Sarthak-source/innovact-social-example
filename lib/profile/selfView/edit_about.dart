import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EditAboutMe extends StatefulWidget {
  @override
  _EditAboutMeState createState() => _EditAboutMeState();
}

class _EditAboutMeState extends State<EditAboutMe> {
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
            margin: EdgeInsets.fromLTRB(12, 0, 12, 12),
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
                      
                      
                     Container(
                       child: Text(
                          'Bio',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                        ),
                     ),
                      SizedBox(
                        height: 16,
                      ),
                      Container(
                        height: 50,
                        child: TextField(
                          maxLength: 500,
                          decoration: InputDecoration(
                            hintText: 'Describe about your background',
                            // hintStyle:
                            //     TextStyle(color: Color(0xffBDBDBD), fontSize: 22),
                            hintStyle: TextStyle(
                                color:
                                    Color(0xffBDBDBD), // Change hint text color here
                                fontSize: 22,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: InputBorder.none,
                            //  counter: Column(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   children: [],
                            //  )
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Education',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'B.Tech, CSE, 2025',
                            hintStyle: TextStyle(
                                color:
                                    Color(0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xffBDBDBD)),
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      // ListTile(
                      //   leading: Icon(Icons.cancel, color: Colors.red),
                      //   title: Text('IIT Kharagpur, BTech, CSE, 2025'),
                      // ),
                      Row(
                        children: [
                          Container(
                            height: 35,
                            width: 32,
                            child: IconButton(
                              icon: SvgPicture.asset(
                                "assets/profileIcons/cross.svg",
                              ),
                              onPressed: () =>
                                  {}, // Placeholder for notification action
                            ),
                          ),
                          Text('IIT Kharagpur, BTech, CSE, 2025'),
                        ],
                      ),
                  
                      const Text(
                        'Location',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'Delhi, India',
                            hintStyle: TextStyle(
                                color:
                                    Color(0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xffBDBDBD)),
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      // ListTile(
                      //   leading: Icon(Icons.cancel, color: Colors.red),
                      //   title: Text('New Delhi, India'),
                      // ),
                      Row(
                        children: [
                          Container(
                            height: 35,
                            width: 32,
                            child: IconButton(
                              icon: SvgPicture.asset(
                                "assets/profileIcons/cross.svg",
                              ),
                              onPressed: () =>
                                  {}, // Placeholder for notification action
                            ),
                          ),
                          Text('New Delhi, India'),
                        ],
                      ),
                  
                      const Text(
                        'Socials',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'https://www.link.com',
                            hintStyle: TextStyle(
                                color:
                                    Color(0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xffABABAB)),
                                borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                      Row(
                        children: [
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
                                  onPressed:
                                      () {}, // Placeholder for notification action
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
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
                                    "assets/profileIcons/git_logo.svg",
                                  ),
                                  onPressed:
                                      () {}, // Placeholder for notification action
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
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
                                    "assets/profileIcons/link.svg",
                                  ),
                                  onPressed:
                                      () {}, // Placeholder for notification action
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: GestureDetector(
                                  onTap: () => {},
                                  child: SvgPicture.asset(
                                    "assets/profileIcons/cross.svg",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 40,
                      ),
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
