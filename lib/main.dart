import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_recru/Widget/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Views/page_presentation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  const String keyFirstLaunch = 'is_first_launch';
  final bool isFirstLaunch = prefs.getBool(keyFirstLaunch) ?? true;

  runApp(MyApp(isFirstLaunch: isFirstLaunch));
}

class MyApp extends StatelessWidget {
  final bool isFirstLaunch;

  const MyApp({super.key, required this.isFirstLaunch});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MY RECRU',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: isFirstLaunch 
          ? const ScreenSplash()
          : const PagePresentation(),
    );
  }
}