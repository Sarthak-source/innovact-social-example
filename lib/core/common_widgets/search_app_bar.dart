import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/search_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';

class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchAppBar(
      {super.key,
      required this.context,
      this.tabController,
      this.cubit,
      this.bottom,
      this.onTap,
      this.onSearchTap});

  final BuildContext context;
  final TabController? tabController;
  final Cubit? cubit;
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
            backgroundImage: AssetImage('assets/splash_image.png'),
            radius: 12,
          ),
        ),
      ).withHotspot(
         hotspotSize: Size(15, 15),
            hotspotOffset: Offset(7, 3),
            order: 3,
            title: '',
            text:
                'You can update/add your skills, bio, additional links, profile picture and other settings by clicking on this icon',
          ),
      title: SearchField(
        onTap: onSearchTap,
      ),
      actions: [
        Container(
          margin: EdgeInsets.only(right: 10),
          width: 38, // Ensures the container is a perfect circle
          height: 38, // Same as width
          decoration: BoxDecoration(
            color: const Color.fromRGBO(242, 242, 242, 1), // Grey color
            shape: BoxShape.circle, // Makes it circular
          ),
          child: IconButton(
            icon: const SvgIconWidget(
              assetName: 'assets/notification.svg',
              size: 18, // Size of the icon
            ),
            onPressed: () {
               Navigator.pushNamed(context, '/notifications');
            },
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
