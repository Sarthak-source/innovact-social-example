import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EditAboutMe extends StatefulWidget {
  @override
  _EditAboutMeState createState() => _EditAboutMeState();
}

class _EditAboutMeState extends State<EditAboutMe> {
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
                  style: TextStyle(color: Colors.black, fontSize: 32),
                ),
                Container(
                 
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Row(
                          children: const [
                            Icon(Icons.monetization_on,
                                color: Colors.black, size: 18),
                            SizedBox(width: 4),
                            Text('110', style: TextStyle(color: Colors.black)),
                          ],
                        ),
                      ),
                      SizedBox(width: 16),
                      Icon(Icons.settings, color: Colors.black),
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
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const Text(
                  'Bio',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    maxLength: 500,
                    decoration: InputDecoration(
                      hintText: 'Describe about your background',
                      hintStyle: TextStyle(color: Colors.grey),

                      border: InputBorder.none,
                      //  counter: Column(
                      //   mainAxisAlignment: MainAxisAlignment.start,
                      //   children: [],
                      //  )
                    ),
                  ),
                ),
                const SizedBox(height: 13),
                const Text(
                  'Education',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    textAlignVertical: TextAlignVertical(y: 1),
                    decoration: InputDecoration(
                      hintText: 'B.Tech, CSE, 2025',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffBDBDBD)),
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.cancel, color: Colors.red),
                  title: Text('IIT Kharagpur, BTech, CSE, 2025'),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Location',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    textAlignVertical: TextAlignVertical(y: 1),
                    decoration: InputDecoration(
                      hintText: 'Delhi, India',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffBDBDBD)),
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.cancel, color: Colors.red),
                  title: Text('New Delhi, India'),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Socials',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 39,
                  child: TextField(
                    textAlignVertical: TextAlignVertical(y: 1),
                    decoration: InputDecoration(
                      hintText: 'https://www.link.com',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xffBDBDBD)),
                          borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.facebook, color: Colors.grey),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.linked_camera, color: Colors.grey),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.link, color: Colors.grey),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.cancel, color: Colors.red),
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 115,
                      height: 36,
                      child: ElevatedButton(
                        onPressed: () {},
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
    );
  }
}
