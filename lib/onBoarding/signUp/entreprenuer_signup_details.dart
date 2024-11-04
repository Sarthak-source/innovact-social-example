import 'package:flutter/material.dart';

class UserInfoForm extends StatefulWidget {
  @override
  _UserInfoFormState createState() => _UserInfoFormState();
}

class _UserInfoFormState extends State<UserInfoForm> {
  final TextEditingController _instituteController = TextEditingController();
  final TextEditingController _graduationYearController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  String? _selectedDegree;
  String? _selectedRole;

  final List<String> _degrees = ['B.Sc in Computer Science', 'B.Tech', 'M.Sc', 'MBA'];
  final List<String> _roles = ['Founder', 'Engineer', 'Designer', 'Product Manager'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tell us more about you"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(child: Divider(color: Colors.blue, thickness: 2)),
                Expanded(child: Divider(color: Colors.blue, thickness: 2)),
                Expanded(child: Divider(color: Colors.blue, thickness: 2)),
              ],
            ),
            SizedBox(height: 24),
            TextField(
              controller: _instituteController,
              decoration: InputDecoration(
                labelText: "Institute name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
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
                labelText: "Select your degree",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _graduationYearController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Year of graduation",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _companyController,
              decoration: InputDecoration(
                labelText: "I work at",
                hintText: "Company/Startup name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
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
            TextField(
              controller: _locationController,
              decoration: InputDecoration(
                labelText: "Where are you from",
                hintText: "City, Country",
                border: OutlineInputBorder(),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                // Handle save and continue action
              },
              child: Text("Save & Continue"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48), backgroundColor: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _instituteController.dispose();
    _graduationYearController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    super.dispose();
  }
}
