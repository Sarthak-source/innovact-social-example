import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:myapp/features/on_boarding/presentation/sign_up/interest_selection.dart';
import 'package:myapp/features/on_boarding/presentation/sign_up/project_indicator.dart';


class EntreprenuerSignupDetails extends StatefulWidget {
  const EntreprenuerSignupDetails({super.key});

  @override
  _EntreprenuerSignupDetailsState createState() => _EntreprenuerSignupDetailsState();
}

class _EntreprenuerSignupDetailsState extends State<EntreprenuerSignupDetails> {
  final TextEditingController _instituteController = TextEditingController();
  final TextEditingController _graduationYearController =
      TextEditingController();
  final TextEditingController _companyController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();

  int? graduationYear;

  String? _selectedDegree;
  String? _selectedRole;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _focusNode1 = FocusNode();
  final FocusNode _focusNode2 = FocusNode();
  final FocusNode _focusNode3 = FocusNode();
  final FocusNode _focusNode4 = FocusNode();
  final FocusNode _focusNode5 = FocusNode();
  bool hasText = false;
  bool hasText1 = false;
  bool hasText2 = false;
  bool hasText3 = false;
  bool hasText4 = false;
  bool hasText5 = false;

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

  // final FocusNode _instituteFocus = FocusNode();
  // final FocusNode _graduationYearFocus = FocusNode();
  // final FocusNode _companyFocus = FocusNode();
  // final FocusNode _locationFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
    _focusNode1.addListener(() {
      setState(() {});
    });
    _focusNode2.addListener(() {
      setState(() {});
    });
    _focusNode3.addListener(() {
      setState(() {});
    });
      _focusNode4.addListener(() {
      setState(() {});
    });
      _focusNode5.addListener(() {
      setState(() {});
    });
    _instituteController.addListener(() {
      setState(() {
        hasText = _instituteController.text.isNotEmpty;
      });
    });
    _yearController.addListener(() {
      setState(() {
        hasText3 = _yearController.text.isNotEmpty;
      });
    });
    _companyController.addListener(() {
      setState(() {
        hasText3 = _companyController.text.isNotEmpty;
      });
    });
    _locationController.addListener(() {
      setState(() {
        hasText5 = _locationController.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _instituteController.dispose();
    _graduationYearController.dispose();
    _companyController.dispose();
    _locationController.dispose();
    // _instituteFocus.dispose();
    // _graduationYearFocus.dispose();
    // _companyFocus.dispose();
    // _locationFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isFocused = _focusNode.hasFocus;
    bool isFocused1 = _focusNode1.hasFocus;
    bool isFocused2 = _focusNode2.hasFocus;
    bool isFocused3 = _focusNode2.hasFocus;
    bool isFocused4 = _focusNode2.hasFocus;
    bool isFocused5 = _focusNode2.hasFocus;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Container(
            child: Text(
          "Tell us more about you",
          style: TextStyle(
              fontSize: 18, color: Colors.black, fontWeight: FontWeight.w500),
        )),
        centerTitle: true,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/back_icon.svg', // Replace with your SVG path
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgressIndicatorWidget(currentStep: 2),
            SizedBox(height: 20),
            Text(
              'Institute name',
              style: TextStyle(color: Color(0xff5A5961)),
            ),
            TextField(
              focusNode: _focusNode,
              controller: _instituteController,
              decoration: InputDecoration(
                hintText: "Institute name",
               hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                filled: true,
                fillColor:
                    (isFocused || hasText) ? Color(0xffEFF8FF) : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
              ),
            ),
            SizedBox(height: 12),
            Text('Select your degree',
                style: TextStyle(color: Color(0xff5A5961))),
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
              hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
                fillColor: (isFocused2 || _selectedDegree != null)
                    ? Color(0xffEFF8FF)
                    : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
              ),
            ),
            SizedBox(height: 12),
            Text('Year of graduation',
                style: TextStyle(color: Color(0xff5A5961))),
            TextField(
              focusNode: _focusNode2,
              controller: _yearController,
              decoration: InputDecoration(
                hintText: "Year of graduation",
               hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                filled: true,
                fillColor: (isFocused2 || graduationYear != null)
                    ? Color(0xffEFF8FF)
                    : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() { graduationYear = int.tryParse(value);});
              },
            ),
            SizedBox(height: 12),
            Text('I work at', style: TextStyle(color: Color(0xff5A5961))),
            TextField(
              controller: _companyController,
              focusNode: _focusNode3,
              decoration: InputDecoration(
                hintText: "Company/Startup name",
               hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                filled: true,
                fillColor:
                    (isFocused3 || hasText3) ? Color(0xffEFF8FF) : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
              ),
            ),
            SizedBox(height: 12),
            Text('Role', style: TextStyle(color: Color(0xff5A5961))),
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
                hintText: "Select your role",
                hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
                fillColor: (isFocused4 || _selectedRole != null)
                    ? Color(0xffEFF8FF)
                    : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
              ),
            ),
            SizedBox(height: 12),
            Text('Where are you from',
                style: TextStyle(color: Color(0xff5A5961))),
            TextField(
              controller: _locationController,
              focusNode: _focusNode5,
              decoration: InputDecoration(
                hintText: "Where are you from",
               hintStyle: TextStyle(
                  color: Color(0xff93919E), // Change hint text color here
                  fontSize: 16,
                  fontWeight: FontWeight.normal // Optionally change the font size
                ),
                filled: true,
                fillColor:
                    (isFocused5 || hasText5) ? Color(0xffEFF8FF) : Colors.white,
                enabledBorder: hasText
                    ? OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(
                            8), // Only border radius when text is filled
                      ) // No border when the text is filled
                    : OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.4),
                        ),
                      ),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Color(0xff1070FF), width: 1),
                ),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () async {
                // await FirebaseFirestore.instance.collection('users').doc(widget.uid).update({
                //   'institute': instituteController.text,
                //   'location': locationController.text,
                //   'degree': selectedDegree,
                //   'graduationYear': graduationYear
                // });
                // nextScreen(
                //   context: context, userData: {}, nextScreen: InterestSelectionScreen(), message: 'more info updated successfully',
                // );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => InterestSelectionScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                backgroundColor: Color(0xff1070FF),
                minimumSize: Size(double.infinity, 48),
              ),
              child: Text(
                "Save and Continue",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
