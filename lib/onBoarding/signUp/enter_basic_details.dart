import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/models/userModel.dart';
import 'package:flutter_svg/svg.dart';
import 'package:myapp/onBoarding/signUp/more_about_you.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';

import '../../services/apiServices/userServices.dart';
import '../../services/httpErrorHandler.dart';
import '../../utils/nextScreen.dart';
import '../../utils/snackbar.dart';

class BasicDetailsScreen extends StatefulWidget {
  const BasicDetailsScreen({super.key});

  @override
  _BasicDetailsScreenState createState() => _BasicDetailsScreenState();
}

class _BasicDetailsScreenState extends State<BasicDetailsScreen> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController bioController = TextEditingController();
  final TextEditingController _controller = TextEditingController();
  int _charCount = 0;
  final int _maxCharCount = 500;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _focusNode1 = FocusNode();
  final FocusNode _focusNode2 = FocusNode();
  bool hasText = false;
  bool hasText1 = false;
  bool hasText2 = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
    _focusNode1.addListener(() {
      setState(() {});
    });
    _focusNode2.addListener(() {
      setState(() {});
    });
    _controller.addListener(() {
      setState(() {
        _charCount = _controller.text.length;
      });
    });
    firstNameController.addListener(() {
      setState(() {
        hasText = firstNameController.text.isNotEmpty;
      });
    });
    lastNameController.addListener(() {
      setState(() {
        hasText1 = lastNameController.text.isNotEmpty;
      });
    });
    bioController.addListener(() {
      setState(() {
        hasText2 = bioController.text.isNotEmpty;
      });
    });
    _controller.addListener(() {
      setState(() {
        hasText2 = _controller.text.isNotEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isFocused = _focusNode.hasFocus;
    bool isFocused1 = _focusNode1.hasFocus;
    bool isFocused2 = _focusNode2.hasFocus;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Enter basic details",
          style: TextStyle(
              fontSize: 18, color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/back_icon.svg', // Replace with your SVG path
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgressIndicatorWidget(currentStep: 1),
            SizedBox(height: 20),
            Text(
              'First Name',
              style: TextStyle(color: Color(0xff5A5961)),
            ),
            TextField(
              controller: firstNameController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: "First Name",
                hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16, // Optionally change the font size
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor:
                    (isFocused || hasText) ? Color(0xffEFF8FF) : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),

                counterText: '', // Hide default counter
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Last Name',
              style: TextStyle(color: Color(0xff5A5961)),
            ),
            TextField(
              controller: lastNameController,
              focusNode: _focusNode1,
              decoration: InputDecoration(
                hintText: "Last Name",
                hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16, // Optionally change the font size
                ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor:
                    (isFocused1 || hasText1) ? Color(0xffEFF8FF) : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: Color(0xff1070FF),
                    width: 1,
                  ),
                ),

                counterText: '', // Hide default counter
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Bio',
              style: TextStyle(color: Color(0xff5A5961)),
            ),
            Stack(
              // TextField(
              //   controller: _controller,
              //   maxLines: 5,
              //   decoration: InputDecoration(
              //     suffixText: '$_charCount/$_maxCharCount', // Display count in right corner
              //     suffixStyle: TextStyle(color: Colors.grey), // Style the counter text
              //     hintText: "Tell people about yourself",
              //     border: OutlineInputBorder(),
              //   ),
              // ),
              children: [
                TextField(
                  controller: _controller,
                  focusNode: _focusNode2,
                  decoration: InputDecoration(
                    hintText: "Tell people about yourself",
                    hintStyle: TextStyle(
                      color: Color(0xff93919E), // Change hint text color here
                      fontSize: 16, // Optionally change the font size
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),

                    filled: true,
                    fillColor: (isFocused2 || hasText2)
                        ? Color(0xffEFF8FF)
                        : Colors.white,
                    enabledBorder: hasText
                        ? OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(
                                8), // Only border radius when text is filled
                          ) // No border when the text is filled
                        : OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Colors.grey.withOpacity(0.4),
                            ),
                          ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          BorderSide(color: Color(0xff1070FF), width: 1),
                    ),

                    counterText: '', // Hide default counter
                  ),
                  maxLength: _maxCharCount,
                  maxLines: 5,
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Text(
                    '$_charCount/$_maxCharCount',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            Spacer(),
            Container(
              margin: EdgeInsets.all(10),
              child: ElevatedButton(
                onPressed: () async {
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(widget.uid)
                      .update({
                    'firstName': firstNameController.text,
                    'lastName': lastNameController.text,
                    'bio': bioController.text
                  });
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            MoreAboutYouScreen(uid: widget.uid)),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  backgroundColor: Color(0xff1070FF),
                  minimumSize: Size(double.infinity, 48),
                ),
                child: Text(
                  "Continue",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Future<void> nextScreen() async {
  //   Map<String, dynamic> userData = {
  //
  //   };
  //   http.Response response = await UserServices().updateUser(userData);
  //   if(context.mounted){
  //     httpErrorHandle(res: response, context: context, onSuccess: () {
  //         showSnackbar("user info updated successfully", context);
  //         Navigator.push(context,MaterialPageRoute(builder: (context) {
  //           return MoreAboutYouScreen();
  //         },));
  //     },);
  //   }
  //   // Navigator.push(
  //   //   context,
  //   //   MaterialPageRoute(
  //   //       builder: (context) =>
  //   //           MoreAboutYouScreen()),
  //   // );
  // }
}
