import 'package:flutter/material.dart';
import 'package:myapp/onBoarding/signUp/more_about_you.dart';
import 'package:myapp/onBoarding/signUp/project_indicator.dart';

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
  

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(child: Text("Enter basic details")),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          //  mainAxisAlignment: MainAxisAlignment.center,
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
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 2),
                ),
                counterText: '', // Hide default counter
              ),
            
            ),
            SizedBox(height: 20),
             Text('Last Name'),
            TextField(
              controller: lastNameController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                 hintText: "Last Name",
                border: OutlineInputBorder(),
                filled: true,
                fillColor: isFocused ? Color(0xffEFF8FF) : Colors.white,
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
            Stack(
          children: [
            TextField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: InputDecoration(
                 hintText: "Tell people about yourself",
                border: OutlineInputBorder(),
                filled: true,
                fillColor: isFocused ? Color(0xffEFF8FF) : Colors.white,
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
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => MoreAboutYouScreen()),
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
}
