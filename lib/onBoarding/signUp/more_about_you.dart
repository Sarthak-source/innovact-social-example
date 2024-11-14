// ignore_for_file: unused_import

import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/svg.dart';
import 'package:myapp/onBoarding/signUp/create_your_account.dart';
import 'package:myapp/onBoarding/signUp/interest_selection.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';

import '../../models/userModel.dart';
import '../../services/apiServices/userServices.dart';
import '../../services/httpErrorHandler.dart';
import '../../utils/nextScreen.dart';
import '../../utils/snackbar.dart';

class MoreAboutYouScreen extends StatefulWidget {
  const MoreAboutYouScreen({super.key});


  @override
  _MoreAboutYouScreenState createState() => _MoreAboutYouScreenState();
}
String dropdownvalue = 'B.Sc in Computer Science';  
 var items = [    
    'B.A in Business Management',
    'B.Sc in Computer Science',
    
  ];
class _MoreAboutYouScreenState extends State<MoreAboutYouScreen> {
  TextEditingController instituteController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController yearController=TextEditingController();
  String? selectedDegree;
  int? graduationYear;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _focusNode1 = FocusNode();
  final FocusNode _focusNode2 = FocusNode();
  final FocusNode _focusNode3 = FocusNode();
  bool hasText = false;
  bool hasText1 = false;
  bool hasText2 = false;
  bool hasText3 = false;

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
    _focusNode3.addListener(() {
      setState(() {});
    });
    instituteController.addListener(() {
      setState(() {
        hasText = instituteController.text.isNotEmpty;
      });
    });
   yearController.addListener(() {
      setState(() {
        hasText2 = yearController.text.isNotEmpty;
      });
    });
    locationController.addListener(() {
      setState(() {
        hasText2 = locationController.text.isNotEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isFocused = _focusNode.hasFocus;
    bool isFocused1 = _focusNode1.hasFocus;
    bool isFocused2 = _focusNode2.hasFocus;
   bool isFocused3 = _focusNode2.hasFocus;
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset : false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
                  "Tell us more about you",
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
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            ProgressIndicatorWidget(currentStep: 2),
            SizedBox(height: 20),
            Text(
              'Institute name',
              style: TextStyle(color: Color(0xff5A5961)),
            ),
            TextField(
              focusNode: _focusNode,
              controller: instituteController,
              decoration: InputDecoration(
                hintText: "Institute name",
                hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                filled: true,
                fillColor:
                    (isFocused || hasText) ? Color(0xffEFF8FF) : Colors.white,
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
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
               
              ),
            ),
            SizedBox(height: 20),
             Text('Select your degree',
                style: TextStyle(color: Color(0xff5A5961))),
            Container(
              width: double.infinity,
              child: DropdownButtonFormField(
                dropdownColor: Colors.white,
                value: selectedDegree,
                
                         borderRadius: BorderRadius.all(Radius.circular(15)),
                         isExpanded: false,
                         isDense: true,
              
                        //  menuMaxHeight: 45,
                // items: [
                  
                  
                //   DropdownMenuItem(
                    
                //     value: "B.Sc in Computer Science",
                //     child: Container(
                //       margin: EdgeInsets.all(9),
                //       child: Text("B.Sc in Computer Science")),
                //   ),
                //   DropdownMenuItem(
                //     value: "B.A in Business Management",
                //     child: Text("B.A in Business Management"),
                //   ),
                //   // Add more degrees here
                // ],
                 items: items.map((String items) {
                  
                  return DropdownMenuItem(
                    value: items,
                    child: Container(
                      width:250,
                      child:  Text(items)),
                  );
                }).toList(),
                // onChanged: (value) {
                //   setState(() {
                //     selectedDegree = value;
                //   });
                // },
                 onChanged: (String? newValue) { 
                  setState(() {
                    dropdownvalue = newValue!;
                  });
                },
                decoration: InputDecoration(
                  
                  hintText: "Select your degree",
                 hintStyle: TextStyle(
                    color: Color(0xff93919E), // Change hint text color here
                    fontSize: 16,
                    fontWeight: FontWeight.normal // Optionally change the font size
                  ),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                  ),
                   fillColor:
                      (isFocused3 || selectedDegree != null) ? Color(0xffEFF8FF) : Colors.white,
                  enabledBorder: hasText3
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
                ),
              ),
            ),
            SizedBox(height: 20),
            Text('Year of graduation',
                style: TextStyle(color: Color(0xff5A5961))),
            TextField(
              focusNode: _focusNode1,
             
              decoration: InputDecoration(
                hintText: "Year of graduation",
              hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                 filled: true,
                fillColor:
                    (isFocused1 || graduationYear != null) ? Color(0xffEFF8FF) : Colors.white,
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
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
               
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  graduationYear = int.tryParse(value);
                });
              },
            ),
            SizedBox(height: 20),
            Text('Where are you from',
                style: TextStyle(color: Color(0xff5A5961))),
            TextField(
              controller: locationController,
              focusNode: _focusNode2,
              decoration: InputDecoration(
                hintText: "Where are you from",
               hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                  filled: true,
               fillColor:
                    (isFocused2 || hasText2) ? Color(0xffEFF8FF) : Colors.white,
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
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
               
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () async {
                Map<String, dynamic> userData = {
                  'institute_name':instituteController.text,
                  'degree':selectedDegree??"degree",
                  'graduation_year':graduationYear.toString()??"2024",
                  'location':locationController.text,
                };
                nextScreen(context: context, newData:userData, nextScreen: InterestSelectionScreen(), message: "data updated successfully");
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: Color(0xff1070FF),
                minimumSize: Size(double.infinity, 48),
              ),
              child: Text(
                "Save and Continue",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

}
