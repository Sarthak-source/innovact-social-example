import 'package:flutter/material.dart';

class EditInterest extends StatefulWidget {
  const EditInterest({super.key});

  @override
  State<EditInterest> createState() => _EditInterestState();
}

class _EditInterestState extends State<EditInterest> {
   List<String> interests = [
    "IOS developer", "Backend engineer", "Designer", "Legal head",
    "Marketer", "MongoDB"," developer", "Backend engineer", 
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
            const Text(
              'I am interested in  ',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 4),
          
           
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Marketing,machine learning,etc',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
           
            const SizedBox(height: 16),
            const Text(
              'Location',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 4),
            Text("Let everyone know what you’re interested in"),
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
                  backgroundColor: Colors.grey.shade200,
                  labelStyle: TextStyle(
                    color: isSelected ? Color(0xff1070FF) : Colors.black,
                  ),
                   side: BorderSide(
                    color: isSelected
                        ? Color(0xff1070FF)
                        : Colors
                            .transparent, // Blue border when selected, transparent when not
                    width: 1, // Border width
                  ),
                );
              }).toList(),
            ),
         
            const SizedBox(height: 16),
            
         
           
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