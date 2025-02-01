import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:recase/recase.dart';

class IdeaStatusDropdown extends StatefulWidget {
  final String initialValue;
  final Function(String) onStatusChanged;

  const IdeaStatusDropdown({
    super.key,
    required this.initialValue,
    required this.onStatusChanged,
  });

  @override
  State<IdeaStatusDropdown> createState() => _IdeaStatusDropdownState();
}

class _IdeaStatusDropdownState extends State<IdeaStatusDropdown> {
  late String currentValue;

  @override
  void initState() {
    super.initState();
    currentValue = widget.initialValue.titleCase;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: currentValue,
      alignment: AlignmentDirectional.center,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      icon: const Icon(
        Icons.arrow_drop_down,
        color: Colors.black,
      ),
      underline: Container(),
      dropdownColor:  Colors.white,
      items: ["Ideation", "Prototype", "MVP", "Scaling"]
          .map((status) => DropdownMenuItem(
                value: status,
                child: Text(status,style: TextStyle(color: Colors.black),),
              ))
          .toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            currentValue = value;
          });
          widget.onStatusChanged(value);
        }
      },
    );
  }
}

class ProjectStatusDropdown extends StatefulWidget {
  final String initialValue;
  final Function(String) onStatusChanged;

  const ProjectStatusDropdown({
    super.key,
    required this.initialValue,
    required this.onStatusChanged,
  });

  @override
  State<ProjectStatusDropdown> createState() => _ProjectStatusDropdownState();
}

class _ProjectStatusDropdownState extends State<ProjectStatusDropdown> {
  late String currentValue;

  @override
  void initState() {
    super.initState();
    currentValue = widget.initialValue.titleCase;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      
      value: currentValue,
      alignment: AlignmentDirectional.center,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      icon: const Icon(
        Icons.arrow_drop_down,
       color: Colors.black,
      ),
      underline: Container(),
      dropdownColor:  Colors.white,
      items: ["Completed", "Just Started", "In Progress", "Near Completion"]
          .map((status) => DropdownMenuItem(
                value: status,
                child: Text(status,style: TextStyle(color: Colors.black),),
              ))
          .toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            currentValue = value;
          });
          widget.onStatusChanged(value);
        }
      },
    );
  }
}