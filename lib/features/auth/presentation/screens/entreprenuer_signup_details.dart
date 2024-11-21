import 'package:flutter/material.dart';

class EntreprenuerSignupDetails extends StatefulWidget {
  const EntreprenuerSignupDetails({super.key});

  @override
  _EntreprenuerSignupDetailsState createState() =>
      _EntreprenuerSignupDetailsState();
}

class _EntreprenuerSignupDetailsState extends State<EntreprenuerSignupDetails> {
  final TextEditingController _instituteController = TextEditingController();
  final TextEditingController _graduationYearController =
      TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  String? _selectedDegree;
  String? _selectedRole;

  final List<String> _degrees = [
    'B.Sc in Computer Science',
    'B.Tech',
    'M.Sc',
    'MBA'
  ];
  final List<String> _roles = [
    'Founder',
    'Engineer',
    'Designer',
    'Product Manager'
  ];

  final FocusNode _instituteFocus = FocusNode();
  final FocusNode _graduationYearFocus = FocusNode();
  final FocusNode _companyFocus = FocusNode();
  final FocusNode _locationFocus = FocusNode();

  @override
  void dispose() {
    _instituteController.dispose();
    _graduationYearController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    _instituteFocus.dispose();
    _graduationYearFocus.dispose();
    _companyFocus.dispose();
    _locationFocus.dispose();
    super.dispose();
  }

  OutlineInputBorder _getInputBorder(FocusNode focusNode) {
    return OutlineInputBorder(
      borderSide: BorderSide(
        color: focusNode.hasFocus ? Colors.blue : Colors.grey,
        width: 2,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Tell us more about youu"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(children: [
        Column(
      //    crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24),
            Text(
              "Institute name ",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            TextField(
              controller: _instituteController,
              focusNode: _instituteFocus,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "Institute name",
                border: _getInputBorder(_instituteFocus),
                focusedBorder: _getInputBorder(_instituteFocus),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Select your degree",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            DropdownButtonFormField<String>(
              value: _selectedDegree,
              items: _degrees.map((degree) {
                return DropdownMenuItem(
                  value: degree,
                  child: Text(degree),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDegree = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Select your degree",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Year of graduation ",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            TextField(
              controller: _graduationYearController,
              focusNode: _graduationYearFocus,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "Year of graduation",
                border: _getInputBorder(_graduationYearFocus),
                focusedBorder: _getInputBorder(_graduationYearFocus),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Company/Startup name ",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            TextField(
              controller: _companyController,
              focusNode: _companyFocus,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "Company/Startup name",
                border: _getInputBorder(_companyFocus),
                focusedBorder: _getInputBorder(_companyFocus),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "Role ",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            DropdownButtonFormField<String>(
              value: _selectedRole,
              items: _roles.map((role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedRole = value;
                });
              },
              decoration: InputDecoration(
                labelText: "Role",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Text(
              "City, Country ",
              style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0)),
            ),
            TextField(
              controller: _locationController,
              focusNode: _locationFocus,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: "City, Country",
                border: _getInputBorder(_locationFocus),
                focusedBorder: _getInputBorder(_locationFocus),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Handle save and continue action
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
                backgroundColor: Colors.blue,
              ),
              child: Text("Save & Continue",
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ]),
    );
  }
}
