import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/models/userModel.dart';
import 'package:myapp/services/apiServices/userServices.dart';

class EditAboutMe extends StatefulWidget {
  final UserModel user;

  const EditAboutMe({super.key, required this.user});
  @override
  _EditAboutMeState createState() => _EditAboutMeState();
}

class _EditAboutMeState extends State<EditAboutMe> {
  late TextEditingController _bioController;
  late TextEditingController _universityController;
  bool isUniversitySelected = false;

  String? userBio;
  String university = ' ';
  String? location;
  @override
  void initState() {
    userBio = widget.user.bio;
    university = widget.user.university;
    isUniversitySelected = university.isNotEmpty;

    super.initState();
    // Initialize the TextEditingController with the existing bio
    _universityController = TextEditingController();
    _bioController = TextEditingController(text: userBio);
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed
    _universityController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _clearUniversity() {
    setState(() {
      university = ''; // Clear the university text
      _universityController.clear(); // Clear the TextField
      isUniversitySelected = false;
    });
  }

  void validate(String bio, String university) {
    if (bio.isEmpty || university.isEmpty) {
      // Show an alert dialog if either bio or university is empty
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Check Your Details Properly"),
            content: Text(bio.isEmpty
                ? "Please Add Your Bio"
                : "Please Add Your University"),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    }
  }

  void saveAbout() async {
    // Update user interests in the current state

    setState(() {
      widget.user.bio = userBio.toString();
      widget.user.university = university;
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
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 22),
                        ),
                      ),
                      SizedBox(
                        height: 16,
                      ),
                      Container(
                        height: 50,
                        child: TextField(
                          controller: _bioController,
                          maxLength: 500,
                          decoration: InputDecoration(
                            hintText: 'Describe about your background',
                            hintStyle: TextStyle(
                              color: Color(
                                  0xffBDBDBD), // Change hint text color here
                              fontSize: 22,
                              fontWeight: FontWeight.normal,
                            ),
                            border: InputBorder.none,
                          ),
                          onChanged: (value) {
                            setState(() {
                              userBio = value; // Update the userBio on change
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Education',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 39,
                        child: TextField(
                          controller: _universityController,
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'B.Tech, CSE, 2025',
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
                          onChanged: (text) {
                            setState(() {
                              university = text;
                              isUniversitySelected =
                                  true; // Update the university text as the user types
                            });
                          },
                        ),
                      ),
                      isUniversitySelected
                          ? Row(
                              children: [
                                Container(
                                  height: 35,
                                  width: 32,
                                  child: IconButton(
                                    icon: SvgPicture.asset(
                                      "assets/profileIcons/cross.svg",
                                    ),
                                    onPressed:
                                        _clearUniversity, // Placeholder for notification action
                                  ),
                                ),
                                Text(university.isNotEmpty
                                    ? university
                                    : 'No University Selected'),
                              ],
                            )
                          : SizedBox(
                              height: 15,
                            ),

                      const Text(
                        'Location',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'Kolkata, India',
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
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 22),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 39,
                        child: TextField(
                          textAlignVertical: TextAlignVertical(y: 0.35),
                          decoration: InputDecoration(
                            hintText: 'https://www.link.com',
                            hintStyle: TextStyle(
                                color: Color(
                                    0xffBDBDBD), // Change hint text color here
                                fontSize: 14,
                                fontWeight: FontWeight
                                    .normal // Optionally change the font size
                                ),
                            border: OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: Color(0xffABABAB)),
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
                                    color:
                                        const Color.fromRGBO(242, 242, 242, 1),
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
                                    color:
                                        const Color.fromRGBO(242, 242, 242, 1),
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
                                    color:
                                        const Color.fromRGBO(242, 242, 242, 1),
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
                              onPressed: () {
                                validate(userBio.toString(), university);
                                saveAbout();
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
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
