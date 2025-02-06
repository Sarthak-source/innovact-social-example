import 'dart:developer';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/common_widgets/bottom_animation_bar.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_cubit.dart';
import 'package:inovact/core/shared_cubits/profile_cubit/profile_state.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_one_screen.dart';
import 'package:inovact/features/auth/presentation/controller/auth_bloc.dart';
import 'package:inovact/features/connections/presentation/screens/connections_screen.dart';
import 'package:inovact/features/home/presentation/screens/home_feed_screen.dart';
import 'package:inovact/features/messages/presentation/controllers/message_cubit.dart';
import 'package:inovact/features/messages/presentation/controllers/message_state.dart';
import 'package:inovact/features/messages/presentation/screens/messages_screen.dart';
import 'package:inovact/features/on_boarding/presentation/screens/profile_type.dart';
import 'package:inovact/features/splash/presentation/screens/splash_screen.dart';
import 'package:inovact/features/teams/presentation/screens/team_screen.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class BottomBar extends HookWidget {
  final int initialIndex;
  const BottomBar({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    // Using `useState` to manage the selected index state
    final selectedIndex = useState(0);
    final socket = useState<io.Socket?>(null);

    // List of widget options for different screens
    final List<Widget> widgetOptions = <Widget>[
      const HomePage(),
      ConnectionRequestsScreen(),
      //ProfileScreen(),
      PostStepOne(),
      //WelcomeScreen(),
      TeamsScreen(),
      //LoginScreen(),
      MessageListScreen(),
      //ConfirmationScreen(),
    ];

    final messageCubit = context.read<MessageCubit>();

    useEffect(() {
      messageCubit.initializeSocket(socket);

      return () {
        socket.value
            ?.dispose(); // Dispose the socket connection on widget unmount
      };
    }, []);

    return BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, profileState) {
      if (profileState.isLoading) {
        return Scaffold(
            body: Center(child: CircularProgressIndicator.adaptive()));
      } else if (profileState.profileData == null) {
        return BlocBuilder<MessageCubit, MessageState>(
            builder: (context, state) {
          final messageCubit = context.read<MessageCubit>();

          // Listen to socket messages
          if (socket.value != null && !state.isConnected) {
            socket.value!.on('private_message', (data) {
              messageCubit.addMessage(data);
            });

            socket.value!.onConnectError((error) {
              log('Socket connection error in MyApp: $error');
              messageCubit.setConnectionError('Connection error'); // Use method
            });
          }

          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Something went wrong'),
                  SizedBox(height: 16.0),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.exit_to_app),
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => WelcomeScreen(),
                            ),
                          );
                        },
                      ),
                      TextButton(
                        child: Text('Exit'),
                        onPressed: () async {
                          context.read<AuthBloc>().logoutUser();
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => WelcomeScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        });
      } else {
        if (profileState.profileData!['profile_complete']) {
          return Scaffold(
            backgroundColor: Colors.white,
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            floatingActionButton: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: BackdropFilter(
                filter:
                    ImageFilter.blur(sigmaX: 7.0, sigmaY: 7.0), // Blur effect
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
                                  builder: (context) => PostStepOne()),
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
            ).withHotspot(
              hotspotSize: Size(MediaQuery.of(context).size.width * 0.85, 30),
              order: 4,
              title: '',
              text:
                  'Post your projects, ideas or thoughts by tapping on this button. Also navigate different menus to chat, network and team',
            ),
            body: Center(
              child: widgetOptions[
                  selectedIndex.value], // Show the corresponding screen
            ),
          );
        } else {
          return ProfileTypeScreen();
        }
      }
    });
  }
}
