import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/models/userModel.dart';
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
        title: Text("Enter basic details"),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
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
            Text('First Name'),
            TextField(
              controller: firstNameController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                 hintText: "First Name",
                border: OutlineInputBorder(),
                filled: true,
                fillColor: isFocused ? Color(0xffEFF8FF) : Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 1),
                ),
                counterText: '', // Hide default counter
              ),
            
            ),
            SizedBox(height: 20),
             Text('Last Name'),
            TextField(
              controller: lastNameController,
              focusNode: _focusNode1,
              decoration: InputDecoration(
                 hintText: "Last Name",
                border: OutlineInputBorder(),
                filled: true,
                fillColor: isFocused1 ? Color(0xffEFF8FF) : Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 2),
                ),
                counterText: '', // Hide default counter
              ),
        
            ),
            SizedBox(height: 20),
             Text('Bio'),

            Stack(// TextField(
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
                border: OutlineInputBorder(),
                filled: true,
                fillColor: isFocused2 ? Color(0xffEFF8FF) : Colors.white,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 2),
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
                onPressed: () async{
                  nextScreen(
                    context: context, userData: {}, nextScreen: MoreAboutYouScreen(), message: 'details updated successfully',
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
