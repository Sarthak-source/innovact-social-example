import 'package:flutter/material.dart';

class CustomDropDownWidget extends StatefulWidget {
  const CustomDropDownWidget({Key? key}) : super(key: key);

  @override
  State<CustomDropDownWidget> createState() => _CustomDropDownWidgetState();
}

class _CustomDropDownWidgetState extends State<CustomDropDownWidget> {
   String? selectedDegree;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select your degree',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Container(
              width: 250,
              margin: EdgeInsets.all(16),
              child: DropdownButtonFormField<String>(
                value: selectedDegree,
                items: [
                  DropdownMenuItem(
                    value: 'B.Sc in Computer Science',
                    child: SizedBox(
                      width:400,
                      child:  Text('B.Sc in Computer Science')),
                  ),
                  DropdownMenuItem(
                    value: 'B.Sc in Computer Science',
                    child: SizedBox(
                      width:400,
                      child:  Text('B.Sc in Computer Science')),
                  ),
                 
                ],
                onChanged: (value) {
                  setState(() {
                    selectedDegree = value;
                  });
                },
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: TextStyle(color: Colors.grey[600], fontSize: 16),
                icon: Icon(Icons.arrow_drop_down, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
