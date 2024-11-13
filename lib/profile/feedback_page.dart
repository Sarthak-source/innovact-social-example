import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  @override
  Widget build(BuildContext context) {
        return Scaffold(
      
      body: Column(
        children: [
            Container(
            margin: EdgeInsets.fromLTRB(12, 30, 12, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Feedback',
                  style: TextStyle(color: Colors.black, fontSize: 32),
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
                const SizedBox(height: 16),
                const Text(
                  'Title',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Improvement on...',
                        hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15)
                        ),
                      ),
                    ),
                  ],
                ),
              
               
               
                
                const SizedBox(height: 16),
                const Text(
                  'Feedback',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    TextField(
                      maxLines: 6,
                      decoration: InputDecoration(
                        hintMaxLines: 5,
                        
                        hintText: 'This could be added...',
                        hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color:Color(0xffBDBDBD) ),
                          borderRadius: BorderRadius.circular(15)
          
                        ),
                        
                      ),
                    ),
                  ],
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
                          'Submit',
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