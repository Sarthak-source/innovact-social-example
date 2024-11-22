import 'package:flutter/material.dart';

class SearchField extends StatefulWidget {
  final VoidCallback? onTap; // Use VoidCallback for consistency and make it final

  const SearchField({
    super.key,
    this.onTap,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35,
      margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(242, 242, 242, 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child:   Center(
          child: TextField(
            onTap: widget.onTap,
            decoration: InputDecoration(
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
