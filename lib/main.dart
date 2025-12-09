import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:paypeek/controllers/salary_controller.dart';
import 'package:paypeek/controllers/settings_controller.dart';
import 'package:paypeek/screens/splash_screen.dart';
import 'package:paypeek/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize controllers
  Get.put(SalaryController());
  Get.put(SettingsController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PayTrack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}