// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/screens/home_search_screen.dart';
import 'package:inovact/features/home/presentation/widgets/idea.dart';
import 'package:inovact/features/home/presentation/widgets/projects.dart';
import 'package:inovact/features/home/presentation/widgets/thoughts.dart';

class HomePage extends HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    final state = context.watch<HomeCubit>().state;

    // Hook for TabController
    final tabController =
        useTabController(initialLength: 3, initialIndex: state.currentIndex);

    // Effect hook to change the tab when the cubit state changes
    useEffect(() {
           if (GetStorage().read('app_tour_seen') == null ||
          GetStorage().read('app_tour_seen') == false) {
        Future.microtask(() {
          HotspotProvider.of(context).startFlow();
          GetStorage().write('app_tour_seen', true);
        });
      }
      tabController.animateTo(state.currentIndex);
      return null;
    }, [state.currentIndex]);

    return Scaffold(
      appBar: SearchAppBar(
        context: context,
        tabController: tabController,
        cubit: cubit,
        bottom: bottomTab(tabController, cubit, context),
        onSearchTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SearchScreen()),
          );
        },
        onTap: () {
          Navigator.pushNamed(context, '/profile');
        },
      ),
      body: _getBodyForTab(state.currentIndex),
    );
  }

  PreferredSizeWidget bottomTab(
      TabController tabController, HomeCubit cubit, BuildContext context) {
    final tabBar = TabBar(
      controller: tabController,
      onTap: cubit.changeTab,
      labelColor: const Color.fromRGBO(15, 111, 255, 1),
      unselectedLabelColor: Colors.grey,
      indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
      indicatorWeight: 4.0,
      isScrollable: true,
      tabs: const [
        Tab(text: "Projects"),
        Tab(text: "Ideas"),
        Tab(text: "Thoughts"),
      ],
    );

    return PreferredSize(
      preferredSize: tabBar.preferredSize,
      child: tabBar
          .withHotspot(
            order: 1,
            title: '',
            text:
                'Post your first project, idea, and thoughts. You can do so by clicking on the + button below',
            hotspotSize: Size(MediaQuery.of(context).size.width * 0.55,
                MediaQuery.of(context).size.height * 0.03),
            hotspotOffset: Offset(MediaQuery.of(context).size.width * -0.09,
                MediaQuery.of(context).size.height * 0.009),
          )
          .withHotspot(
            hotspotSize: Size(MediaQuery.of(context).size.width * 0.55,
                MediaQuery.of(context).size.height * 0.03),
            hotspotOffset: Offset(MediaQuery.of(context).size.width * -0.09,
                MediaQuery.of(context).size.height * 0.009),
            order: 2,
            title: '',
            text:
                'You can request to join a team by clicking on the “Join Team” button',
          ),
    );
  }

  Widget _getBodyForTab(int currentIndex) {
    switch (currentIndex) {
      case 0:
        return const ProjectsView();
      case 1:
        return const IdeasView();
      case 2:
        return const ThoughtsView();
      case 3:
        return Container();
      default:
        return const Center(child: Text("Page not found"));
    }
  }
}
