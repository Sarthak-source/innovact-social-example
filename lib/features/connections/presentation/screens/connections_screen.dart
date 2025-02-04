import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/features/connections/presentation/controllers/connections_cubit.dart';
import 'package:inovact/features/connections/presentation/widgets/connections.dart';
import 'package:inovact/features/connections/presentation/widgets/requests.dart';

class ConnectionRequestsScreen extends HookWidget {
  final bool isNotification;
  final int initialIndex;
  const ConnectionRequestsScreen(
      {super.key, this.isNotification = false, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ConnectionsCubit>();
    final state = context.watch<ConnectionsCubit>().state;
    final tabController =
        useTabController(initialLength: 2, initialIndex: initialIndex);

    useEffect(() {
      tabController.animateTo(initialIndex);
      return null;
    }, [state.currentIndex]);

    TabBar tabBar() {
      return TabBar(
        controller: tabController,
        onTap: cubit.changeTab,
        labelColor: const Color.fromRGBO(15, 111, 255, 1),
        unselectedLabelColor: Colors.grey,
        indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
        indicatorWeight: 4.0,
        isScrollable: true,
        tabAlignment: TabAlignment.center,
        tabs: [
          Tab(text: 'Connections'),
          Tab(
            //text: 'Requests',
            child: Row(
              children: [
                Text('Requests'),
                SizedBox(
                  width: 5,
                ),
                state.requests.isNotEmpty
                    ? Icon(
                        Icons.circle,
                        color: Color(0xFFFF7575),
                        size: 12,
                      )
                    : SizedBox.shrink(),
              ],
            ),
          ),
        ],
      );
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: SearchAppBar(
            flipLeading: isNotification? true:false,
            bottom: tabBar(),
            context: context,
            tabController: tabController,
            cubit: cubit),
        body: TabBarView(
          controller: tabController,
          children: [
            ConnectionsTab(),
            RequestsTab(),
          ],
        ),
      ),
    );
  }
}
