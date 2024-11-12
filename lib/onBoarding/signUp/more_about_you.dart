// ignore_for_file: unused_import

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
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

class _MoreAboutYouScreenState extends State<MoreAboutYouScreen> {
  TextEditingController instituteController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  String? selectedDegree;
  int? graduationYear;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Container(child: Text("Tell us more about you")),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
         mainAxisAlignment: MainAxisAlignment.start,
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           ProgressIndicatorWidget(currentStep: 2),
            SizedBox(height: 20),
             Text('Institute name'),
            TextField(
              controller: instituteController,
              decoration: InputDecoration(
                hintText: "Institute name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
             Text('Select your degree'),

            DropdownButtonFormField<String>(
              value: selectedDegree,
              items: [
                DropdownMenuItem(
                  value: "B.Sc in Computer Science",
                  child: Text("B.Sc in Computer Science"),
                ),
                DropdownMenuItem(
                  value: "B.A in Business Management",
                  child: Text("B.A in Business Management"),
                ),
                // Add more degrees here
              ],
              onChanged: (value) {
                setState(() {
                  selectedDegree = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Select your degree",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
             Text('Year of graduation'),
            TextField(
              decoration: InputDecoration(
                hintText: "Year of graduation",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {
                  graduationYear = int.tryParse(value);
                });
              },
            ),
            SizedBox(height: 20),
            Text('Where are you from'),
            TextField(
              controller: locationController,
              decoration: InputDecoration(
                hintText: "Where are you from",
                border: OutlineInputBorder(),
              ),
            ),
           Spacer(),
            ElevatedButton(
              onPressed: () async {
                // await FirebaseFirestore.instance.collection('users').doc(widget.uid).update({
                //   'institute': instituteController.text,
                //   'location': locationController.text,
                //   'degree': selectedDegree,
                //   'graduationYear': graduationYear
                // });
                nextScreen(
                  context: context, userData: {}, nextScreen: InterestSelectionScreen(), message: 'more info updated successfully',
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) => InterestSelectionScreen(uid:"")),
                // );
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
