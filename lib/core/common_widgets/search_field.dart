import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class SearchField extends HookWidget {
  final VoidCallback? onTap;
  final TextEditingController? controller;

  const SearchField({super.key, this.onTap, this.controller});

  @override
  Widget build(BuildContext context) {
    final localController =
        useTextEditingController(); // Local controller for fallback
    final effectiveController = controller ?? localController;

    return Container(
      height: 35,
      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(242, 242, 242, 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: TextField(
          onTap: onTap,
          controller: effectiveController,
          decoration: const InputDecoration(
            hintText: 'Search',
            hintStyle: TextStyle(color: Colors.grey),
            prefixIcon: Icon(Icons.search, color: Colors.grey),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
