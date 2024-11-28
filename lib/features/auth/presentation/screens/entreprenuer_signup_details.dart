import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart'; // Ensure you import your custom text field widget

class EntreprenuerSignupDetails extends HookWidget {
  const EntreprenuerSignupDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final _instituteController = useTextEditingController();
    final _graduationYearController = useTextEditingController();
    final _companyController = useTextEditingController();
    final _locationController = useTextEditingController();

    final _selectedDegree = useState<String?>(null);
    final _selectedRole = useState<String?>(null);

    final _instituteFocus = useFocusNode();
    final _graduationYearFocus = useFocusNode();
    final _companyFocus = useFocusNode();
    final _locationFocus = useFocusNode();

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

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Tell us more about youu"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 48.0 ),

        child: Column(
          children: [
            SizedBox(height: 24),
            CustomTextField(
              label: "Institute name",
              controller: _instituteController,
              hintText: "Institute name",
            ),
            SizedBox(height: 16),
            Text(
              "Select your degree",
              style: TextStyle(color: Colors.black),
            ),
            DropdownButtonFormField<String>(
              value: _selectedDegree.value,
              items: _degrees.map((degree) {
                return DropdownMenuItem(
                  value: degree,
                  child: Text(degree),
                );
              }).toList(),
              onChanged: (value) {
                _selectedDegree.value = value;
              },
              decoration: InputDecoration(
                hintText: "Select your degree",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            CustomTextField(
              label: "Year of graduation",
              controller: _graduationYearController,
              hintText: "Year of graduation",
            ),
            SizedBox(height: 16),
            CustomTextField(
              label: "Company/Startup name",
              controller: _companyController,
              hintText: "Company/Startup name",
            ),
            SizedBox(height: 16),
            Text(
              "Role",
              style: TextStyle(color: Colors.black),
            ),
            DropdownButtonFormField<String>(
              value: _selectedRole.value,
              items: _roles.map((role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role),
                );
              }).toList(),
              onChanged: (value) {
                _selectedRole.value = value;
              },
              decoration: InputDecoration(
                labelText: "Role",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            CustomTextField(
              label: "City, Country",
              controller: _locationController,
              hintText: "City, Country",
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
              child: Text("Save & Continue", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
