import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EditInterest extends StatefulWidget {
  const EditInterest({super.key});

  @override
  State<EditInterest> createState() => _EditInterestState();
}

class _EditInterestState extends State<EditInterest> {
  List<String> interests = [
    "IOS developer",
    "Backend engineer",
    "Designer",
    "Legal head",
    "Marketer",
    "MongoDB",
    " developer",
    "Backend engineer",
  ];
  List<String> selectedInterests = [];

  void toggleInterest(String interest) {
    setState(() {
      if (selectedInterests.contains(interest)) {
        selectedInterests.remove(interest);
      } else {
        selectedInterests.add(interest);
      }
    });
  }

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
              style: TextStyle(color: Colors.black, fontSize: 32,fontWeight: FontWeight.w500),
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
                      onPressed: () => {} // Placeholder for notification action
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
                IconButton(
                      icon: SvgPicture.asset(
                        'assets/back_icon.svg', // Replace with your SVG path
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
              
                const Text(
                  'I’m interested in  ',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
                ),
                const SizedBox(height: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                       height: 50,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Marketing,machine learning,etc',
                          hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xffBDBDBD)),
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        Stack(
                          children: [
                           Chip(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          50), // Same border radius as Container
                    ),
                    label: Text("Interest",style: TextStyle(color: Colors.black),),
                    backgroundColor: const Color(0xffF8F8F8),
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
                        SizedBox(
                          width: 7,
                        ),
                       Stack(
                      children: [
                        Chip(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                          50), // Same border radius as Container
                    ),
                    label: Text("Interest",style: TextStyle(color: Colors.black),),
                    backgroundColor: const Color(0xffF8F8F8),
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
                  ],
                ),
                const SizedBox(height: 24),
                
                Text("Let everyone know what you’re interested in"),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: interests.map((interest) {
                    bool isSelected = selectedInterests.contains(interest);
                    return ChoiceChip(
                      padding: EdgeInsets.symmetric(horizontal: 0),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: Color(0xff9C9C9C)),
                        borderRadius: BorderRadius.circular(
                            50), // Same border radius as Container
                      ),
                      showCheckmark: false,
                      label: Text(interest),
                      selected: isSelected,
                      onSelected: (selected) => toggleInterest(interest),
                      selectedColor: Color(0xffE3EEFF),
                      backgroundColor: Color(0xffF8F8F8),
                      labelStyle: TextStyle(
                        color: isSelected ? Color(0xff1070FF) : Colors.black,
                      ),
                      side: BorderSide(
                        color: isSelected
                            ? Color(0xff1070FF)
                            : Color(
                                0xff9C9C9C), // Blue border when selected, transparent when not
                        width: 1, // Border width
                      ),
                    );
                  }).toList(),
                ),
                SizedBox(
                  height: 90,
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
    );
  }
}
