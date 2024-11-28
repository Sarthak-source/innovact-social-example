import 'package:flutter/material.dart';
import 'package:inovact/features/home/presentation/widgets/post_card.dart';

class ThoughtsView extends StatelessWidget {
  const ThoughtsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [PostCard()],
      ),
    );
  }
}
