import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:developer';

import 'package:inovact/core/common_widgets/radio_seclector.dart';
import 'package:inovact/features/profile/presentation/controllers/profile_screen_cubit.dart';

class DeleteAccountPage extends StatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  State<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  bool isOther = false;
  String? selectedReason;
  final TextEditingController otherReasonController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void handledelete() {
    if (_formKey.currentState?.validate() ?? false) {
      // Collect user input
      final reason = selectedReason == 'Other reasons'
          ? otherReasonController.text
          : selectedReason;

      log('Reason for deletion: $reason');
      context.read<ProfileScreenCubit>().deleteAccount(
          selectedReason ?? '', otherReasonController.text, context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Account deletion request submitted.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Delete Account")),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                  'Sorry to see you go!\nTo help us improve our platform, please let us know why you are deleting your account. Your feedback is valuable to us and will be kept confidential'),
              const SizedBox(height: 20),
              ReusableRadioButton(
                sentences: [
                  'Lack of interest and engagement',
                  'Privacy concerns',
                  'Negative experience',
                  'Technical issues',
                  'Other reasons',
                ],
                onSelectionChanged: (val) {
                  setState(() {
                    selectedReason = val;
                    isOther = val == 'Other reasons';
                  });
                },
              ),
              const SizedBox(height: 15),
              Visibility(
                visible: isOther,
                child: TextFormField(
                  controller: otherReasonController,
                  maxLines: 3,
                  maxLength: 500,
                  decoration: InputDecoration(
                    hintText: 'Please specify',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (isOther && (value == null || value.trim().isEmpty)) {
                      return 'Please specify your reason';
                    }
                    return null;
                  },
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: handledelete,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: const Color.fromARGB(255, 2, 73, 205),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Delete Account',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Are you sure you want to delete your account? if you proceed, all of your data and information will be permanently deleted',
                style: TextStyle(
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
