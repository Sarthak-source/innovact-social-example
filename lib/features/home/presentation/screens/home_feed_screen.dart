import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:myapp/features/home/presentation/controllers/home_cubit.dart';
import 'package:myapp/features/home/presentation/widgets/idea.dart';
import 'package:myapp/features/home/presentation/widgets/projects.dart';
import 'package:myapp/features/home/presentation/widgets/thoughts.dart';
import 'package:myapp/features/profile/presentation/screens/profile.dart';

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
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        leading: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          },
          child: Container(
            margin: const EdgeInsets.fromLTRB(15, 10, 0, 5),
            child: const CircleAvatar(
              backgroundImage: AssetImage('assets/Group 198.png'),
              radius: 20,
            ),
          ),
        ),
        title: Container(
          height: 35,
          margin: const EdgeInsets.fromLTRB(0, 10, 0, 5),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(242, 242, 242, 1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Searchh',
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(242, 242, 242, 1),
              borderRadius: BorderRadius.circular(22),
            ),
            child: IconButton(
              icon:
                  const Icon(Icons.notifications_outlined, color: Colors.black),
              onPressed: () {},
            ),
          ),
        ],
        bottom: TabBar(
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
        ),
      ),
      body: _getBodyForTab(state.currentIndex),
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
