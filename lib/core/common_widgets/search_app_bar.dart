import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/search_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';

class SearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    required this.context,
    this.tabController,
    this.cubit,
    this.bottom,
    this.onTap,
    this.onSearchTap,
    this.flipLeading=false,
  });

  final BuildContext context;
  final TabController? tabController;
  final Cubit? cubit;
  final PreferredSizeWidget? bottom;
  final void Function()? onTap;
  final void Function()? onSearchTap;
  final bool flipLeading;

  @override
  State<SearchAppBar> createState() => _SearchAppBarState();

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0.0));
}

class _SearchAppBarState extends State<SearchAppBar> {
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  int _unseenNotifications = 0;

  @override
  void initState() {
    super.initState();
    _loadNotificationCount();
  }

  Future<void> _loadNotificationCount() async {
    String? count = await _secureStorage.read(key: 'unseen_notifications');
    setState(() {
      _unseenNotifications = int.tryParse(count ?? '0') ?? 0;
    });
  }

  void _resetNotificationCount() async {
    await _secureStorage.write(key: 'unseen_notifications', value: '0');
    setState(() {
      _unseenNotifications = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      leading:widget.flipLeading? IconButton(onPressed: (){
        Navigator.of(context).pop();
      }, icon: Icon(Icons.arrow_back)):InkWell(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.fromLTRB(15, 10, 0, 5),
          child: const CircleAvatar(
            backgroundImage: AssetImage('assets/splash_image.png'),
            radius: 12,
          ),
        ),
      ).withHotspot(
        hotspotSize: const Size(15, 15),
        hotspotOffset: const Offset(7, 3),
        order: 3,
        title: '',
        text:
            'You can update/add your skills, bio, additional links, profile picture and other settings by clicking on this icon',
      ),
      title: SearchField(
        onTap: widget.onSearchTap,
      ),
      actions: [
        Stack(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 10),
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(242, 242, 242, 1),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const SvgIconWidget(
                  assetName: 'assets/notification.svg',
                  size: 18,
                ),
                onPressed: () {
                  _resetNotificationCount();
                  Navigator.pushNamed(context, '/notifications');
                },
              ),
            ),
            if (_unseenNotifications > 0)
              Positioned(
                right: 10,
                top: 0,
                child: CircleAvatar(
                  radius: 4,
                  backgroundColor: Color(0xFF1271ff),
                ),
              ),
          ],
        ),
      ],
      bottom: widget.bottom,
    );
  }
}
