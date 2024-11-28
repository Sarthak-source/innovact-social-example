import 'package:flutter/material.dart';
import 'package:inovact/features/home/presentation/widgets/post_card.dart';

class IdeasView extends StatelessWidget {
  const IdeasView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          PostCard(),
        ],
      ),
    );
  }
}
