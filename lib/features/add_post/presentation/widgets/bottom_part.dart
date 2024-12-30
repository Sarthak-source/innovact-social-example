import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/bool_ext.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_bloc.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_events.dart';
import 'package:inovact/features/add_post/presentation/controller/add_post_state.dart';
import 'package:inovact/features/add_post/presentation/widgets/next_button.dart';

class BottomPart extends StatelessWidget {
  final void Function()? onPressed;
  final bool offstage;

  const BottomPart({
    super.key,
    required this.onPressed,
    required this.offstage,
  });

  @override
  Widget build(BuildContext context) {
    //TODO: IDEA AND THOUGTHS SHOULD HAVE NOT ICONS
    return BlocBuilder<PostBloc, PostState>(builder: (context, state) {
      return Container(
        decoration: BoxDecoration(
          color: Color(0xFFF4F4F4),
          boxShadow: [
            BoxShadow(
              color:
                  Colors.grey.withValues(alpha: 0.1), // Lighter shadow on sides
              offset: Offset(-2, -2), // Shadow on the left side only
              blurRadius: 1, // Smoother left shadow
              spreadRadius: 1, // Slight spread for the sides
            ),
            BoxShadow(
              color: Colors.grey
                  .withValues(alpha: 0.1), // Same shadow for the right side
              offset: Offset(2, -2), // Shadow on the right side only
              blurRadius: 1,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Offstage(
                offstage: offstage,
                child: state.type == 'Project'
                    ? Row(
                        children: [
                          // Image pick icon
                          GestureDetector(
                            onTap: () =>
                                context.read<PostBloc>().pickImage(context),
                            child: SvgIconWidget(
                              assetName: 'assets/gallery.svg',
                              color: AppColors.appButtonColors,
                              filterColor: state.imageUrl.isNotEmpty,
                            ),
                          ),
                          SizedBox(width: 20),
                          GestureDetector(
                            onTap: () {
                              bool toggled = state.isLinkFieldVisible.toggle();
                              log(toggled.toString());
                              context
                                  .read<PostBloc>()
                                  .add(UpdateLinkUrlEvent(''));
                              context
                                  .read<PostBloc>()
                                  .add(ToggleLinkFieldVisibilityEvent(toggled));
                            },
                            child: SvgIconWidget(
                              assetName: 'assets/union.svg',
                              color: AppColors.appButtonColors,
                              filterColor: (state.linkUrl != ''),
                            ),
                          ),
                        ],
                      )
                    : SizedBox.shrink(),
              ),
              NextButton(
                onPressed: onPressed,
                //child: Text("Next"),
              ),
            ],
          ),
        ),
      );
    });
  }
}
