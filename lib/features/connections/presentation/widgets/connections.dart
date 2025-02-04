import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inovact/core/common_widgets/key_word_chip.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_state.dart';
import 'package:recase/recase.dart';

class ConnectionsTab extends StatelessWidget {
  const ConnectionsTab({super.key});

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

          final connections = state.connections;

          if (connections.isEmpty) {
            return Center(child: Text('No connections found'));
          }

          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: Row(
                  children: [
                    BuildKeywordChip(
                        keyword:
                            "${state.stats?.data.totalConnections.toString()} connections"),
                    BuildKeywordChip(
                        backgroundColor: Color(0xFFF3FFF5),
                        borderColor: Color(0xFFBAFFC4),
                        textColor: Color(0xFF1DB033),
                        keyword:
                            "${state.stats?.data.percentageGrowth.toString()}% Growth"),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => Divider(
                    color: Colors.grey.shade300,
                    thickness: 1,
                  ),
                  itemCount: connections.length,
                  itemBuilder: (context, index) {
                    final connection = connections[index];
                    final user = connection.user; // Access user details
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(user.avatar),
                      ),
                      title: Text('${user.firstName} ${user.lastName}'),
                      subtitle: Text(user.role.titleCase,
                          style: TextStyle(
                              color: Color(0xFFADB5BD), fontSize: 12)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextButton(
                            onPressed: () {
                              // Add your message button logic here
                            },
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                  vertical: 2, horizontal: 10),
                              backgroundColor: AppColors.appButtonColors,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            child: Text('Message'),
                          ),
                          SizedBox(width: 8),
                          IconButton(
                            icon: SvgIconWidget(
                                assetName: 'assets/close.svg', size: 30),
                            onPressed: () {
                              context
                                  .read<ConnectionsCubit>()
                                  .removeConnection(connection.user1);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
