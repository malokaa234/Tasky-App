import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/screens/intro/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName = 'SplashScreen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, OnboarrdingScreen.routeName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff5F33E1),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInLeft(
              duration: const Duration(seconds: 2),
              child: Image.asset('assets/icons/task_icon.png'),
            ),
            const SizedBox(width: 8),
            BounceInDown(
              from: 50,
              delay: const Duration(milliseconds: 500),
              duration: const Duration(milliseconds: 800),
              child: Image.asset('assets/icons/y_icon.png'),
            ),
          ],
        ),
      ),
    );
  }
}
