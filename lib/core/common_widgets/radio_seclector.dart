import 'package:flutter/material.dart';

class ReusableRadioButton extends StatefulWidget {
  final List<String> sentences;
  final Function(String) onSelectionChanged;

  const ReusableRadioButton({
    super.key,
    required this.sentences,
    required this.onSelectionChanged,
  });

  @override
  State<ReusableRadioButton> createState() => _ReusableRadioButtonState();
}

class _ReusableRadioButtonState extends State<ReusableRadioButton> {
  String? _selectedSentence;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.sentences.map((sentence) {
        return RadioListTile<String>(
          contentPadding: EdgeInsets.all(0),
          title: Text(sentence),
          value: sentence,
          groupValue: _selectedSentence,
          onChanged: (value) {
            setState(() {
              _selectedSentence = value;
            });
            widget.onSelectionChanged(value!);
          },
        );
      }).toList(),
    );
  }
}