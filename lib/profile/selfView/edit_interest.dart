import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/models/userModel.dart';
import 'dart:convert'; // For JSON encoding/decoding
import 'package:http/http.dart' as http;
import 'package:myapp/services/apiServices/userServices.dart';

class EditInterest extends StatefulWidget {
  final UserModel user;
  const EditInterest({super.key, required this.user});

  @override
  State<EditInterest> createState() => _EditInterestState();
}

class _EditInterestState extends State<EditInterest> {
  final TextEditingController _interestController = TextEditingController();

  List<Interest> availableInterests = [
    Interest(id: 1, interest: "IOS developer"),
    Interest(id: 2, interest: "Backend engineer"),
    Interest(id: 3, interest: "Designer"),
    Interest(id: 4, interest: "Legal head"),
    Interest(id: 5, interest: "Marketer"),
    Interest(id: 6, interest: "MongoDB"),
    Interest(id: 7, interest: "Flutter developer"),
    Interest(id: 8, interest: "Backend engineer"),
  ];

  late List<Interest> userInterests; // Interests from the user's data
  late List<Interest> currentInterests; // Temporary list to manage selections

  @override
  void initState() {
    super.initState();
    // Initialize the lists from the user data
    userInterests = widget.user.userInterests;
    currentInterests = List.from(userInterests);
  }

  // Add a new interest
  void addInterest(String newInterestName) {
    if (newInterestName.isNotEmpty &&
        !currentInterests
            .any((interest) => interest.interest == newInterestName)) {
      setState(() {
        // Create a new Interest object with a unique id
        final newInterest = Interest(
          id: availableInterests.length + currentInterests.length + 1,
          interest: newInterestName,
        );
        currentInterests.add(newInterest);
      });
      _interestController.clear(); // Clear the input field
    }
  }

  // Remove an existing interest
  void removeInterest(Interest interest) {
    setState(() {
      currentInterests.remove(interest);
    });
  }

  // Toggle interest from available list
  void toggleInterest(Interest interest) {
    setState(() {
      if (currentInterests.contains(interest)) {
        currentInterests.remove(interest);
      } else {
        currentInterests.add(interest);
      }
    });
  }

  void saveInterests() async {
    // Update user interests in the current state
    setState(() {
      widget.user.userInterests = List.from(currentInterests);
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
                        const Text(
                          'I’m interested in',
                          style: TextStyle(
                              fontWeight: FontWeight.w500, fontSize: 22),
                        ),
                        const SizedBox(height: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Input Field for Adding Interests
                            Container(
                              height: 39,
                              child: TextField(
                                  controller:
                                      _interestController, // TextEditingController for input
                                  textAlignVertical: TextAlignVertical(y: 0.35),
                                  decoration: InputDecoration(
                                    hintText:
                                        'Marketing, machine learning, etc',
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
                                  onSubmitted: addInterest),
                            ),
                            const SizedBox(height: 10),
                            // Display Interests in Rows
                            Wrap(
                              spacing: 8,
                              runSpacing: 9,
                              children: currentInterests.map((interest) {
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
                                                156, 156, 156, 1)),
                                        color: const Color.fromRGBO(
                                            248, 248, 248, 1),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        interest.interest
                                            .split(
                                                ' ') // Split the interest into words
                                            .map((word) => word.isNotEmpty
                                                ? word[0].toUpperCase() +
                                                    word
                                                        .substring(1)
                                                        .toLowerCase() // Capitalize each word
                                                : '') // Handle empty words
                                            .join(
                                                ' '), // Join words back into a string
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                    Positioned(
                                      top: -4,
                                      right: -1,
                                      child: GestureDetector(
                                        onTap: () => removeInterest(
                                            interest), // Logic to remove interest
                                        child: SvgPicture.asset(
                                          "assets/profileIcons/cross.svg",
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const Text(
                            "Let everyone know what you’re interested in"),
                        const SizedBox(height: 14),
                        // Predefined Choice Chips
                        Wrap(
                          spacing: 8,
                          runSpacing: 9,
                          children: availableInterests.map((interest) {
                            bool isSelected =
                                currentInterests.contains(interest);
                            return GestureDetector(
                              onTap: () => toggleInterest(
                                  interest), // Handle selection toggle
                              child: Container(
                                padding:
                                    const EdgeInsets.fromLTRB(11, 2, 11, 2),
                                margin: const EdgeInsets.all(2.5),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xff1070FF)
                                        : const Color.fromRGBO(
                                            156, 156, 156, 1),
                                  ),
                                  color: isSelected
                                      ? const Color(0xffE3EEFF)
                                      : const Color.fromRGBO(248, 248, 248, 1),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  interest.interest
                                      .split(' ')
                                      .map((word) => word.isNotEmpty
                                          ? word[0].toUpperCase() +
                                              word.substring(1).toLowerCase()
                                          : '')
                                      .join(' '),
                                  style: TextStyle(
                                    color: isSelected
                                        ? const Color(0xff1070FF)
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),

                        SizedBox(
                            height: MediaQuery.of(context).size.height * 0.18),

                        // Save Button
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            SizedBox(
                              width: 115,
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () {
                                  saveInterests();
                                },
                                child: Text(
                                  'Save',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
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
      ),
    );
  }
}
