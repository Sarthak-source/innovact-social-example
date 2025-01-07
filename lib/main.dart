import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:inovact/core/constants/api_constants.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/core/network/network_dio.dart';
import 'package:inovact/core/shared_cubits/bloc_provider_list.dart';
import 'package:inovact/features/add_post/presentation/screens/add_confimation_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_one_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_three_screen.dart';
import 'package:inovact/features/add_post/presentation/screens/add_post_two_screen.dart';
import 'package:inovact/features/auth/presentation/screens/auth_wrapper.dart';
import 'package:inovact/features/messages/data/data_sources/messages_api_service.dart';
import 'package:inovact/features/profile/presentation/screens/profile.dart';
import 'package:inovact/firebase_options.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

void main() async {
  await dotenv.load();
  log(dotenv.env['CLOUDINARY_API_KEY'].toString());
  final FlutterSecureStorage secureStorage = FlutterSecureStorage();
  String? token = await secureStorage.read(key: 'user_token');

  final io.Socket socket = io.io(
      'http://api.inovact.in:3002/',
      io.OptionBuilder().setTransports(['websocket']).setExtraHeaders(
          {'authorization': token}).build());

  //TODO: DROPDOWN THEME FIX
  WidgetsFlutterBinding.ensureInitialized();
  DioClient dioClient = DioClient(ApiEndpoints.baseUrl);

  MessagesSocketRepository messagesSocketRepository =
      MessagesSocketRepository(dioClient, socket);
  messagesSocketRepository.connect();
  messagesSocketRepository.onPrivateMessage((data) {
    log('Private message received: $data');
  });
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: BlocProviderList.getProviders(context),
      child: MaterialApp(
        //navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        //initialRoute: '/',
        routes: {
          '/post-step-one': (context) => PostStepOne(),
          '/post-step-two': (context) => PostStepTwo(),
          '/post-step-three': (context) => PostStepThree(),
          '/confirmation': (context) => ConfirmationScreen(),
          '/profile': (context) => const ProfileScreen(),
        },
        theme: ThemeData(
          fontFamily: 'Roboto',
          colorScheme:
              ColorScheme.fromSeed(seedColor: AppColors.appButtonColors),
          visualDensity: VisualDensity.adaptivePlatformDensity,
          scaffoldBackgroundColor: Colors.white,
        ),
        home: AuthenticationWrapper(),
      ),
    );
  }
}
