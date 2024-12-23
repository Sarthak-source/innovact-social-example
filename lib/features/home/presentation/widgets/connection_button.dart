import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/home/domain/entities/base.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/controllers/home_state.dart';

class ConnectionButton extends HookWidget {
  const ConnectionButton({
    super.key,
    required this.onConnect,
    required this.onDisconnect,
    required this.project,
  });

  final BaseProject? project;
  final void Function()? onConnect;
  final void Function()? onDisconnect;

  @override
  Widget build(BuildContext context) {
    // Using the hook to manage the connection status locally
    final connectionStatus = useState(project?.connectionStatus);

    return GestureDetector(
      onTap: () {
        if (connectionStatus.value == 'not connected') {
          onConnect!();
          connectionStatus.value = 'pending'; // Update status locally
        } else {
          connectionStatus.value = 'not connected';
          //showSnackbar('Pending request, Try again later', context);
          onDisconnect!();
        }
      },
      child: BlocBuilder<HomeCubit, HomeState>(builder: (context, state) {
        return Row(
          children: [
            SvgIconWidget(
              assetName: connectionStatus.value == 'not connected'
                  ? 'assets/connect.svg'
                  : 'assets/connected.svg',
              color: AppColors.appButtonColors,
              filterColor: false,
              size: 16,
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              connectionStatus.value == 'not connected'
                  ? "Connect"
                  : 'Requested', // Connect button text
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: connectionStatus.value == 'not connected'
                    ? AppColors.appButtonColors
                    : Color(0xFF565656),
              ),
            ),
          ],
        );
      }),
    );
  }
}
