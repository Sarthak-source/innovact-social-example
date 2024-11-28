import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/search_app_bar.dart';
import 'package:inovact/features/home/presentation/controllers/home_cubit.dart';
import 'package:inovact/features/home/presentation/screens/home_search_screen.dart';
import 'package:inovact/features/home/presentation/widgets/idea.dart';
import 'package:inovact/features/home/presentation/widgets/projects.dart';
import 'package:inovact/features/home/presentation/widgets/thoughts.dart';
import 'package:inovact/features/profile/presentation/screens/profile.dart';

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
      tabController.animateTo(state.currentIndex);
      return null;
    }, [state.currentIndex]);

    return Scaffold(
      appBar: SearchAppBar(
        context: context,
        tabController: tabController,
        cubit: cubit,
        bottom: bottomTab(tabController, cubit),
        onSearchTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SearchScreen()),
          );
        },
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        },
      ),
      body: _getBodyForTab(state.currentIndex),
    );
  }

  TabBar bottomTab(TabController tabController, HomeCubit cubit) {
    return TabBar(
      controller: tabController,
      onTap: cubit.changeTab,
      labelColor: const Color.fromRGBO(15, 111, 255, 1),
      unselectedLabelColor: Colors.grey,
      indicatorColor: const Color.fromRGBO(15, 111, 255, 1),
      indicatorWeight: 4.0,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      tabs: const [
        Tab(text: "Projects"),
        Tab(text: "Ideas"),
        Tab(text: "Thoughts"),
      ],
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
