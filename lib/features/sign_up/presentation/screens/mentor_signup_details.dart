import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class MentorSignupDetails extends HookWidget {
  const MentorSignupDetails({super.key});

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
    final _instituteController = useTextEditingController();
    final _graduationYearController = useTextEditingController();
    final _companyController = useTextEditingController();
    final _locationController = useTextEditingController();

    final _instituteFocus = useFocusNode();
    final _graduationYearFocus = useFocusNode();
    final _companyFocus = useFocusNode();
    final _locationFocus = useFocusNode();

    final _selectedDegree = useState<String?>(null);
    final _selectedRole = useState<String?>(null);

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
        title: const Text("Tell us more about you"),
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
            const SizedBox(height: 24),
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
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedDegree.value,
              items: _degrees.map((degree) {
                return DropdownMenuItem(
                  value: degree,
                  child: Text(degree),
                );
              }).toList(),
              onChanged: (value) => _selectedDegree.value = value,
              decoration: const InputDecoration(
                hintText: "Select your degree",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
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
            const SizedBox(height: 16),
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
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedRole.value,
              items: _roles.map((role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role),
                );
              }).toList(),
              onChanged: (value) => _selectedRole.value = value,
              decoration: const InputDecoration(
                labelText: "Role",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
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
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Handle save and continue action
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                backgroundColor: Colors.blue,
              ),
              child: const Text("Save & Continue",
                  style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
