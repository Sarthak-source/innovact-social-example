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
           mainAxisAlignment: MainAxisAlignment.start,
           crossAxisAlignment: CrossAxisAlignment.start,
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
            Text(
              "Select 3 or more to continue",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: interests.map((interest) {
                bool isSelected = selectedInterests.contains(interest);
                return ChoiceChip(
                  padding: EdgeInsets.symmetric(horizontal: 0),
                    shape: RoundedRectangleBorder(
                    
                          borderRadius: BorderRadius.circular(50), // Same border radius as Container
                        ),
                  showCheckmark: false,
                  label: Text(interest),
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
                    width: 0.6, // Border width
                  ),
                );
              }).toList(),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: selectedInterests.length >= 3
                  ? () async {
                      // await FirebaseFirestore.instance.collection('users').doc(widget.uid).update({
                      //   'interests': selectedInterests,
                      //   'isProfileCompleted':true
                      // });
                    nextScreen(
                      context: context, userData: {}, nextScreen: BottomBar(index: 0,), message: 'profile completed successfully',
                    );
                    Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BottomBar(index: 0,)),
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
