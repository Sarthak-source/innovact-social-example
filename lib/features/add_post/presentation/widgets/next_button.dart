import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';

class NextButton extends HookWidget {
  final void Function()? onPressed;
  final String? title;

  const NextButton({
    this.title = 'Next',
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Use useState to manage the buttonText locally
    final buttonTextState = useState<String>('Next');

    // Use BlocBuilder to listen to PostBloc state changes
    return BlocBuilder<PostBloc, PostState>(
      builder: (context, state) {
        log(state.currentStep.toString());
        // Update the buttonText based on the conditions
        String buttonText = 'Next';
        if (state.currentStep == 2 ||
            state.status == 'Completed' ||
            state.type == 'Thought') {
          buttonText = 'Post';
        } else {
          buttonText = title ?? 'Next';
        }

        // Update the local state of the buttonText
        buttonTextState.value = buttonText;

        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.appButtonColors,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
          onPressed: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(state.currentStep==1?"Next" :state.lookingForMembers == true
                ? "Next"
                : state.status == 'Completed'
                    ? 'Post'
                    : state.lookingForMembers == null ||
                            state.lookingForMembers == false
                        ? "Post"
                        : 'Next'), // Display the local buttonText
          ),
        );
      },
    );
  }
}
