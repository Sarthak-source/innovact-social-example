import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_screen.dart';
import 'package:inovact/features/connections/presentation/screens/connections_screen.dart';
import 'package:inovact/features/groups/presentation/screens/team_screen.dart';
import 'package:inovact/features/home/presentation/screens/home_feed_screen.dart';
import 'package:inovact/features/messages/presentation/screens/messages_screen.dart';
import 'package:inovact/features/on_boarding/presentation/screens/profile_type.dart';

class BottomBar extends HookWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    // Using `useState` to manage the selected index state
    final selectedIndex = useState(0);

    // List of widget options for different screens
    final List<Widget> widgetOptions = <Widget>[
      const HomePage(),
      ConnectionRequestsScreen(),
      Step1TitleScreen(),
      TeamsScreen(),
      MessageListScreen(),
    ];

    return BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, profileState) {
      bool isProfileComplete =
          context.read<ProfileCubit>().state.isProfileComplete!;
      if (isProfileComplete) {
        return Scaffold(
          backgroundColor: Colors.white,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          floatingActionButton: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0), // Blur effect
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: BottomNavyBar(
                  showInactiveTitle: true,
                  selectedIndex: selectedIndex.value,
                  showElevation: true,
                  itemCornerRadius: 24,
                  iconSize: 20,
                  curve: Curves.easeIn,
                  onItemSelected: (index) =>
                      selectedIndex.value = index, // Update state
                  items: <BottomNavyBarItem>[
                    BottomNavyBarItem(
                      icon: ReusableIcon(
                        assetPath: "assets/bottom_icon_feed.svg",
                        isSelected: selectedIndex.value == 0,
                      ),
                      title: const Text(
                        '',
                        style: TextStyle(fontSize: 12),
                      ),
                      activeTextColor: Colors.white,
                      activeColor: AppColors.appButtonColors,
                      textAlign: TextAlign.center,
                    ),
                    BottomNavyBarItem(
                      icon: ReusableIcon(
                        assetPath: "assets/bottom_icon_globe.svg",
                        isSelected: selectedIndex.value == 1,
                      ),
                      title: const Text(
                        '',
                        style: TextStyle(fontSize: 12),
                      ),
                      activeColor: AppColors.appButtonColors,
                      activeTextColor: Colors.white,
                      textAlign: TextAlign.center,
                    ),
                    BottomNavyBarItem(
                      icon: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Step1TitleScreen()),
                          );
                        },
                        child: ReusableIcon(
                          assetPath: "assets/bottom_icon_add.svg",
                          isSelected: selectedIndex.value == 2,
                        ),
                      ),
                      title: const Text(
                        '',
                        style: TextStyle(fontSize: 12),
                      ),
                      activeColor: AppColors.appButtonColors,
                      activeTextColor: Colors.white,
                      textAlign: TextAlign.center,
                    ),
                    BottomNavyBarItem(
                      icon: ReusableIcon(
                        assetPath: "assets/bottom_icon_ppl.svg",
                        isSelected: selectedIndex.value == 3,
                      ),
                      title: const Text(
                        '',
                        style: TextStyle(fontSize: 12),
                      ),
                      activeColor: AppColors.appButtonColors,
                      activeTextColor: Colors.white,
                      textAlign: TextAlign.center,
                    ),
                    BottomNavyBarItem(
                      icon: ReusableIcon(
                        assetPath: "assets/bottom_icon_chat.svg",
                        isSelected: selectedIndex.value == 4,
                      ),
                      title: const Text('Messages'),
                      activeColor: AppColors.appButtonColors,
                      activeTextColor: Colors.white,
                      inactiveColor: Colors.black,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
          body: Center(
            child: widgetOptions[
                selectedIndex.value], // Show the corresponding screen
          ),
        );
      } else {
        return const ProfileTypeScreen();
      }
    });
  }
}

/// A beautiful and animated bottom navigation that paints a rounded shape
/// around its [items] to provide a wonderful look.
///
/// Update [selectedIndex] to change the selected item.
/// [selectedIndex] is required and must not be null.
class BottomNavyBar extends StatelessWidget {
  const BottomNavyBar({
    super.key,
    this.selectedIndex = 0,
    this.showElevation = true,
    this.iconSize = 24,
    this.backgroundColor,
    this.shadowColor = Colors.black12,
    this.itemCornerRadius = 50,
    this.containerHeight = 56,
    this.blurRadius = 2,
    this.spreadRadius = 0,
    this.borderRadius,
    this.shadowOffset = Offset.zero,
    this.itemPadding = const EdgeInsets.symmetric(horizontal: 4),
    this.animationDuration = const Duration(milliseconds: 270),
    this.mainAxisAlignment = MainAxisAlignment.spaceBetween,
    this.showInactiveTitle = false,
    required this.items,
    required this.onItemSelected,
    this.curve = Curves.linear,
  }) : assert(items.length >= 2 && items.length <= 5);

  /// The selected item is index. Changing this property will change and animate
  /// the item being selected. Defaults to zero.
  final int selectedIndex;

  /// The icon size of all items. Defaults to 24.
  final double iconSize;

  /// The background color of the navigation bar. It defaults to
  /// [ThemeData.BottomAppBarTheme.color] if not provided.
  final Color? backgroundColor;

  /// Defines the shadow color of the navigation bar. Defaults to [Colors.black12].
  final Color shadowColor;

  /// Whether this navigation bar should show a elevation. Defaults to true.
  final bool showElevation;

  /// Use this to change the item's animation duration. Defaults to 270ms.
  final Duration animationDuration;

  /// Defines the appearance of the buttons that are displayed in the bottom
  /// navigation bar. This should have at least two items and five at most.
  final List<BottomNavyBarItem> items;

  /// A callback that will be called when a item is pressed.
  final ValueChanged<int> onItemSelected;

  /// Defines the alignment of the items.
  /// Defaults to [MainAxisAlignment.spaceBetween].
  final MainAxisAlignment mainAxisAlignment;

  /// The [items] corner radius, if not set, it defaults to 50.
  final double itemCornerRadius;

  /// Defines the bottom navigation bar height. Defaults to 56.
  final double containerHeight;

  /// Used to configure the blurRadius of the [BoxShadow]. Defaults to 2.
  final double blurRadius;

  /// Used to configure the spreadRadius of the [BoxShadow]. Defaults to 0.
  final double spreadRadius;

  /// Used to configure the offset of the [BoxShadow]. Defaults to null.
  final Offset shadowOffset;

  /// Used to configure the borderRadius of the [BottomNavyBar]. Defaults to null.
  final BorderRadiusGeometry? borderRadius;

  /// Used to configure the padding of the [BottomNavyBarItem] [items].
  /// Defaults to EdgeInsets.symmetric(horizontal: 4).
  final EdgeInsets itemPadding;

  /// Used to configure the animation curve. Defaults to [Curves.linear].
  final Curve curve;

  /// Whether this navigation bar should show a Inactive titles. Defaults to false.
  final bool showInactiveTitle;

  @override
  Widget build(BuildContext context) {
    final bgColor = backgroundColor ??
        (Theme.of(context).bottomAppBarTheme.color ?? Colors.white);

    return SafeArea(
      child: Container(
        width: double.infinity,
        height: containerHeight,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        child: Row(
          mainAxisAlignment: mainAxisAlignment,
          children: items.map((item) {
            var index = items.indexOf(item);
            return GestureDetector(
              onTap: () => onItemSelected(index),
              child: _ItemWidget(
                item: item,
                iconSize: iconSize,
                isSelected: index == selectedIndex,
                backgroundColor: bgColor,
                itemCornerRadius: itemCornerRadius,
                animationDuration: animationDuration,
                itemPadding: itemPadding,
                curve: curve,
                showInactiveTitle: showInactiveTitle,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _ItemWidget extends StatelessWidget {
  final double iconSize;
  final bool isSelected;
  final BottomNavyBarItem item;
  final Color backgroundColor;
  final double itemCornerRadius;
  final Duration animationDuration;
  final EdgeInsets itemPadding;
  final Curve curve;
  final bool showInactiveTitle;

  const _ItemWidget({
    Key? key,
    required this.iconSize,
    required this.isSelected,
    required this.item,
    required this.backgroundColor,
    required this.itemCornerRadius,
    required this.animationDuration,
    required this.itemPadding,
    required this.showInactiveTitle,
    this.curve = Curves.linear,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Semantics semantic = Semantics(
      container: true,
      selected: isSelected,
      child: AnimatedContainer(
        width: (showInactiveTitle)
            ? ((isSelected)
                ? MediaQuery.of(context).size.width * 0.11
                : MediaQuery.of(context).size.width * 0.13)
            : ((isSelected)
                ? MediaQuery.of(context).size.width * 0.11
                : MediaQuery.of(context).size.width * 0.5),
        height: double.maxFinite,
        duration: animationDuration,
        curve: curve,
        decoration: BoxDecoration(
          color: isSelected
              ? (item.activeBackgroundColor ?? item.activeColor)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(itemCornerRadius),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: NeverScrollableScrollPhysics(),
          child: Container(
            width: (showInactiveTitle)
                ? ((isSelected)
                    ? MediaQuery.of(context).size.width * 0.11
                    : MediaQuery.of(context).size.width * 0.15)
                : ((isSelected)
                    ? MediaQuery.of(context).size.width * 0.11
                    : MediaQuery.of(context).size.width * 0.5),
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                item.icon,
                // if (isSelected)
                //   Flexible(
                //     child: Container(
                //       padding: itemPadding,
                //       child: DefaultTextStyle.merge(
                //         style: TextStyle(
                //           color: item.activeTextColor ?? item.activeColor,
                //           fontWeight: FontWeight.bold,
                //         ),
                //         maxLines: 1,
                //         textAlign: item.textAlign,
                //         overflow: TextOverflow.ellipsis,
                //         child: item.title,
                //       ),
                //     ),
                //   )
                // else if (isSelected)
                //   SizedBox.shrink()
              ],
            ),
          ),
        ),
      ),
    );
    return item.tooltipText == null
        ? semantic
        : Tooltip(
            message: item.tooltipText!,
            child: semantic,
          );
  }
}

/// The [BottomNavyBar.items] definition.
class BottomNavyBarItem {
  BottomNavyBarItem({
    required this.icon,
    required this.title,
    this.activeColor = Colors.blue,
    this.textAlign,
    this.inactiveColor,
    this.activeTextColor,
    this.activeBackgroundColor,
    this.tooltipText,
  });

  /// Defines this item's icon which is placed in the right side of the [title].
  final Widget icon;

  /// Defines this item's title which placed in the left side of the [icon].
  final Widget title;

  /// The [icon] and [title] color defined when this item is selected. Defaults
  /// to [Colors.blue].
  final Color activeColor;

  /// The [icon] and [title] color defined when this item is not selected.
  final Color? inactiveColor;

  /// The alignment for the [title].
  ///
  /// This will take effect only if [title] it a [Text] widget.
  final TextAlign? textAlign;

  /// The [title] color with higher priority than [activeColor]
  ///
  /// Will fallback to [activeColor] when null
  final Color? activeTextColor;

  /// The [BottomNavyBarItem] background color when active.
  ///
  /// Will fallback to [activeColor] with opacity 0.2 when null
  final Color? activeBackgroundColor;

  /// Will show a tooltip for the item if provided.
  final String? tooltipText;
}

class ReusableIcon extends StatelessWidget {
  final String assetPath;
  final bool isSelected;

  const ReusableIcon({
    super.key,
    required this.assetPath,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        isSelected ? Colors.white : Colors.black,
        BlendMode.srcIn,
      ),
      child: SvgPicture.asset(
        assetPath,
        width: 22,
        height: 22,
      ),
    );
  }
}
