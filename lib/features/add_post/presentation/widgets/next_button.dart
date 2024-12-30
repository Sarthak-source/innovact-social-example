import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class NextButton extends StatelessWidget {
  final void Function()? onPressed;
  final String? title;

  const NextButton({
    this.title = 'Next',
    super.key,
    required this.onPressed, // Store the onPressed callback
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.appButtonColors,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        onPressed: onPressed, // Use the onPressed callback here
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text((state.type != 'Thought') && (state.status!='Completed') &&(state.lookingForMembers) &&(state.currentStep!=2) ? title ?? '' : 'Post'),
        ),
      );
    });
  }
}
