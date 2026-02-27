import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_recru/Views/page_presentation.dart';
import 'package:shared_preferences/shared_preferences.dart';
class ScreenSplash extends StatefulWidget {
  const ScreenSplash({super.key});

  @override
  State<ScreenSplash> createState() => _ScreenSplashState();
}

class _ScreenSplashState extends State<ScreenSplash> {
  @override
  void initState() {
    super.initState();
    _markAsLaunched();
    _goToNextScreen();
  }

  Future<void> _markAsLaunched() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_first_launch', false);
  }

  Future<void> _goToNextScreen() async {
  await Future.delayed(const Duration(seconds: 1));
  Get.offAll(() => const PagePresentation());
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/my_logo.jpg'),
            fit: BoxFit.cover,

          ),
        ),
      ),
    );
  }
}