import 'dart:async';
import 'package:flutter/material.dart';
import 'package:belajar/form_login.dart';
import 'package:belajar/landing_page.dart';
import 'package:belajar/history_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HistoryScreen(),
    );
  }
}

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => SplashScreenState();
// }

// class SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     timerSplashScreen();
//   }

//   timerSplashScreen() {
//     var duration = const Duration(seconds: 5);
//     return Timer(duration, () {
//       Navigator.of(context).pushReplacement(
//         MaterialPageRoute(builder: (_) {
//           return LandingPage(); // ubah ke LandingPage() kalau mau
//         }),
//       );
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Image.asset(
//           'assets/images/Logo.png',
//           width: 122,
//         ),
//       ),
//     );
//   }
// }
