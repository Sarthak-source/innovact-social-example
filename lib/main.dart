import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hotspot/hotspot.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/core/notifications/notification_helper.dart';
import 'package:inovact/core/notifications/notification_service.dart';
import 'package:inovact/core/shared_cubits/bloc_provider_list.dart';
import 'package:inovact/features/add_post/presentation/screens/add_confimation_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_one_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_three_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_two_screen.dart';
import 'package:inovact/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:inovact/features/messages/data/data_sources/messages_api_service.dart';
import 'package:inovact/features/notifications/presentation/pages/notification_screen.dart';
import 'package:inovact/features/profile/presentation/screens/leader_board.dart';
import 'package:inovact/features/profile/presentation/screens/profile.dart';
import 'package:inovact/firebase_options.dart';
import 'package:inovact/features/messages/presentation/controllers/message_cubit.dart';
import 'package:inovact/features/messages/presentation/controllers/message_state.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load();
  await GetStorage.init();
  // Load secure storage token
  final FlutterSecureStorage secureStorage = FlutterSecureStorage();
  String? token = await secureStorage.read(key: 'user_token');

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize socket if the token is available
  MessagesSocketRepository? messagesSocketRepository;
  if (token != null) {
    final io.Socket socket = io.io(
      ApiEndpoints.socketUrl,
      io.OptionBuilder().setTransports(['websocket']).setExtraHeaders(
          {'authorization': token}).build(),
    );

    DioClient dioClient = DioClient(ApiEndpoints.baseUrl);
    messagesSocketRepository = MessagesSocketRepository(dioClient, socket);
    messagesSocketRepository.connect();
  }

    //Initialize push notifications
  await NotificationHelper.initialize();
  await NotificationService.initialize();

  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  //final MessagesSocketRepository? messagesSocketRepository;

  const MyApp({super.key, 
  //this.messagesSocketRepository
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: BlocProviderList.getProviders(context),
      child: 
          // final messageCubit = context.read<MessageCubit>();

          // // Listen to socket messages
          // if (messagesSocketRepository != null && !state.isConnected) {
          //   messagesSocketRepository!.onPrivateMessage((data) {
          //     log('Private message received in MyApp: $data');

          //     messageCubit.addMessage(data); // Use method from MessageCubit
          //   });

          //   messagesSocketRepository!.onConnectError((error) {
          //     log('Socket connection error in MyApp: $error');
          //     messageCubit.setConnectionError('Connection error'); // Use method
          //   });z
          // }

           MaterialApp(
            debugShowCheckedModeBanner: false,
            routes: {
              '/post-step-one': (context) => PostStepOne(),
              '/post-step-two': (context) => PostStepTwo(),
              '/post-step-three': (context) => PostStepThree(),
              '/confirmation': (context) => ConfirmationScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/leaderboard': (context) => LeaderboardScreen(),
              '/notifications': (context) => NotificationScreen(),
              
            },
            theme: ThemeData(
              fontFamily: 'Roboto',
              colorScheme:
                  ColorScheme.fromSeed(seedColor: AppColors.appButtonColors),
              visualDensity: VisualDensity.adaptivePlatformDensity,
              scaffoldBackgroundColor: Colors.white,
              dropdownMenuTheme: DropdownMenuThemeData(
                //backgroundColor: Colors.white,
                //elevation: 3,
                //menuStyle: MenuStyle(backgroundColor:Color()),
                inputDecorationTheme: InputDecorationTheme(
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Colors.blue), // Focused border color
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hintStyle: TextStyle(color: Colors.grey), // Hint text color
                  labelStyle:
                      TextStyle(color: Colors.black), // Label text color
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
              ),
            ),
            home: AuthenticationWrapper(),
          
      ),
    );
  }
}
