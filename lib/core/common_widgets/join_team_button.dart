import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/extensions/responsive_ext.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';

class JoinTeamButton extends StatelessWidget {

   const JoinTeamButton({
    super.key,
    required this.teamId,
  });

  final int? teamId;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: () {
            context.read<HomeCubit>().joinTeam(teamId!, context);
          },
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor:  AppColors.appButtonColors, // Button background color
          ),
          child: Center(
            child: Container(
              width: (context.width/3.5), // Fixed width for button
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgIconWidget(assetName:'assets/join_arrow.svg',color: Colors.white), // Join team icon
                    const SizedBox(width: 8),
                    const Text('Join team',overflow: TextOverflow.ellipsis,), // Join team button text
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
