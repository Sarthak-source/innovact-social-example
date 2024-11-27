import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/core/common_widgets/svg_icon.dart';
import 'package:myapp/features/add_post/presentation/controller/add_post_cubit.dart';
import 'package:myapp/features/add_post/presentation/widgets/next_button.dart';

class BottomPart extends StatelessWidget {
  final void Function()? onPressed;

  const BottomPart({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 4,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              // Image pick icon
              InkWell(
                onTap: () => context.read<PostBloc>().pickImage(context),
                child: SvgIconWidget(assetName: 'assets/gallery.svg'),
              ),
              SizedBox(width: 20),
              InkWell(
                onTap: () {
                  final isVisible =
                      context.read<PostBloc>().state.isLinkFieldVisible;
                  context
                      .read<PostBloc>()
                      .add(ToggleLinkFieldVisibilityEvent(!isVisible));
                },
                child: SvgIconWidget(assetName: 'assets/union.svg'),
              ),
            ],
          ),
          NextButton(
            onPressed: onPressed,
            //child: Text("Next"),
          ),
        ],
      ),
    );
  }
}
