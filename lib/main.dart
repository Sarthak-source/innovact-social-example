import 'package:flutter/material.dart';

import 'package:myapp/landingScreens/bottom_bar.dart';


import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
//import 'package:myapp/Landing_screens/home.dart';

// WidgetsFlutterBinding.ensureInitialized();
// await Firebase.initializeApp(
//   options: DefaultFirebaseOptions.currentPlatform,
// );
// runApp( MyApp());

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
     
      
      home: BottomBar(),
    );
  }
}