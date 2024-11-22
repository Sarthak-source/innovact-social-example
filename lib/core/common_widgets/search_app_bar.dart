import 'package:flutter/material.dart';
import 'package:myapp/core/common_widgets/search_field.dart';
import 'package:myapp/features/home/presentation/controllers/home_cubit.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchAppBar(
      {super.key,
      required this.context,
      required this.tabController,
      required this.cubit,
      required this.bottom,
      this.onTap,this.onSearchTap});

  final BuildContext context;
  final TabController tabController;
  final HomeCubit? cubit;
  final PreferredSizeWidget? bottom;
  final void Function()? onTap;
  final void Function()? onSearchTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      leading: InkWell(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.fromLTRB(15, 10, 0, 5),
          child: const CircleAvatar(
            backgroundImage: AssetImage('assets/Group 198.png'),
            radius: 20,
          ),
        ),
      ),
      title: SearchField(
        onTap:onSearchTap,
      ),
      actions: [
        Container(
          margin: const EdgeInsets.fromLTRB(0, 10, 15, 5),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(242, 242, 242, 1),
            borderRadius: BorderRadius.circular(22),
          ),
          child: IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ),
      ],
      bottom: bottom,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0.0));
}
