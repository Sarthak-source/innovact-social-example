import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/onBoarding/signUp/confirmation_screen.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';

import '../../landingScreens/bottom_bar.dart';
import '../../services/apiServices/userServices.dart';
import '../../services/httpErrorHandler.dart';
import '../../utils/nextScreen.dart';
import '../../utils/snackbar.dart';

class InterestSelectionScreen extends StatefulWidget {
  const InterestSelectionScreen({super.key});


  @override
  _InterestSelectionScreenState createState() => _InterestSelectionScreenState();
}

class _InterestSelectionScreenState extends State<InterestSelectionScreen> {
  List<String> interests = [
    "IOS developer", "Backend engineer", "Designer", "Legal head",
    "Marketer", "MongoDB"," developer", "Backend ",
    "IOS developer", "Backend engineer", "Designer", "Legal head",
    "Marketer", "MongoDB"," developer", "Bckend ",  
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
      resizeToAvoidBottomInset : false,
      appBar: AppBar(
         backgroundColor: Colors.white,
        title: Text("Choose your area of interest",style: TextStyle(fontSize: 18,color: Colors.black,fontWeight: FontWeight.w500),),
        centerTitle: true,
        leading: IconButton(
       icon: SvgPicture.asset(
          'assets/back_icon.svg',  // Replace with your SVG path
  ),
  onPressed: () => Navigator.pop(context),
),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          
          children: [
               SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ProgressIndicatorWidget(currentStep: 4),
              ],
            ),
            SizedBox(height: 20),
            Row(

              children: [
                Text(
                  "Select 3 or more to continue",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            SizedBox(height: 20),
            Column(
                    mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                   spacing: 9,
                   runSpacing: 10,
                  children: interests.map((interest) {
                    bool isSelected = selectedInterests.contains(interest);
                    return SizedBox(
                    height: 25,
                 
                      child: ChoiceChip(
                         padding: EdgeInsets.fromLTRB( 5,3,5,17),
                          shape: RoundedRectangleBorder(
                          
                                borderRadius: BorderRadius.circular(50), // Same border radius as Container
                              ),
                        showCheckmark: false,
                        label: Text(interest,style: TextStyle( fontSize: 12,fontWeight: FontWeight.normal )
                        // Change hint text color here
                        
                        // Optionally change the font size
                                          ),
                        selected: isSelected,
                                    
                        onSelected: (selected) => toggleInterest(interest),
                        selectedColor: Color(0xffE3EEFF),
                        backgroundColor: Color(0xffF8F8F8),
                        labelStyle: TextStyle(
                          color: isSelected ? Color(0xff1070FF) : Color(0xff474747),fontSize: 12
                        ),
                         side: BorderSide(
                          color: isSelected
                              ? Color(0xff1070FF)
                              : Color(0xff594242), // Blue border when selected, transparent when not
                          width: 0.2, // Border width
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            
            Spacer(),
            ElevatedButton(
              onPressed: selectedInterests.length >= 3
                  ? () async {
                Map<String, dynamic> userData = {
                  'profile_complete':true,
                  'user_interests': selectedInterests.map((interest) {
                    return {
                      'id': selectedInterests.indexOf(interest) + 1,
                      'interest': interest,
                    };
                  }).toList(),
                };
                nextScreen(
                      context: context, newData: userData, nextScreen: BottomBar(index: 0,), message: 'profile completed successfully',
                );

              }
                  : null,
              style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                backgroundColor: Color(0xff1070FF),
                minimumSize: Size(double.infinity, 48),
              ),
              child: Text("Continue",style: TextStyle(color: Colors.white),),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
