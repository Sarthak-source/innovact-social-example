import 'package:flutter/material.dart';

class EditSkill extends StatefulWidget {
  const EditSkill({super.key});

  @override
  State<EditSkill> createState() => _EditSkillState();
}

class _EditSkillState extends State<EditSkill> {
  @override
  Widget build(BuildContext context) {
        return Scaffold(
            backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black, fontSize: 24),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: const [
                      Icon(Icons.monetization_on, color: Colors.black, size: 18),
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
      body: Container(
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
           
            const SizedBox(height: 16),
            const Text(
              'I am Expert in',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            const SizedBox(height: 4),
            Container(
              height: 39,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Mern stack, Figma, DaVinci, etc',
                  hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color:Color(0xffBDBDBD) ),
                  borderRadius: BorderRadius.circular(15)
                            
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.error_outline, color: Colors.red),
              title: Text('IIT Kharagpur, BTech, CSE, 2025'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Intermediate in',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            const SizedBox(height: 4),
            Container(
              height: 39,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Mern stack, Figma, DaVinci, etc',
                  hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color:Color(0xffBDBDBD) ),
                  borderRadius: BorderRadius.circular(15)
                            
                  ),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.error_outline, color: Colors.red),
              title: Text('New Delhi, India'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Just Started Learning',
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
            ),
            const SizedBox(height: 4),
            Container(
              height: 39,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Mern stack, Figma, DaVinci, etc',
                  hintStyle: TextStyle(color: Color(0xffBDBDBD)),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color:Color(0xffBDBDBD) ),
                    borderRadius: BorderRadius.circular(15)
              
                  ),
                  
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
                  icon: Icon(Icons.close, color: Colors.red),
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
    );
   }
}