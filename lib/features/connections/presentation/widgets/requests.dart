import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_state.dart';
import 'package:recase/recase.dart';

class RequestsTab extends StatelessWidget {
  const RequestsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: BlocBuilder<ConnectionsCubit, ConnectionsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(child: Text('Error: ${state.error}'));
          }

          final requests = state.requests;

          if (requests.isEmpty) {
            return Center(child: Text('No requests found'));
          }

          return ListView.separated(
            separatorBuilder: (context, index) => Divider(
              color: Colors.grey.shade300,
              thickness: 1,
            ),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];
              final user = request.user; // Access user details
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(user.avatar),
                ),
                title: Text('${user.firstName} ${user.lastName}'),
                subtitle: Text(user.role.titleCase, style: TextStyle(color: Color(0xFFADB5BD), fontSize: 12)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: SvgIconWidget(assetName: 'assets/close.svg', size: 30),
                      onPressed: () {
                        // Add your close button logic here
                      },
                    ),
                    IconButton(
                      icon: SvgIconWidget(assetName: 'assets/select.svg', size: 40, color: AppColors.appButtonColors),
                      onPressed: () {

                        context.read<ConnectionsCubit>().acceptConnection(user.id);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
