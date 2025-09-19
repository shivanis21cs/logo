import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // change if needed
      body: Dialog.fullscreen(
        child: Lottie.asset(
          'assets/logo_animation.json', // your Lottie JSON path
          width: 1000,   // adjust size
          height: 1000,  // adjust size
          repeat: true, // repeat infinitely
          animate: true,
        ),
      ),
    );
  }
}
