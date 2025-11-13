import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:roll_dice/core/dependency_injection/di.dart';
import 'package:roll_dice/core/routes/app_routes.dart';

import 'package:roll_dice/presentation/screen/splash_screen/splash_screen.dart';

void main() {
  DependencyInjection().dependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      initialRoute: AppRoutes.splashscreen,
      getPages: AppRoutes.routes,
    );
  }
}
