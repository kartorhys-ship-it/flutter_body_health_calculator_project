import 'package:flutter/material.dart';

import 'app/app_theme.dart';
import 'features/splash/splash_screen_ui.dart';

void main() {
  runApp(const BodyHealthApp());
}

class BodyHealthApp extends StatelessWidget {
  const BodyHealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Body ว้าว',
      debugShowCheckedModeBanner: false,
      theme: bodyHealthTheme,
      home: const SplashScreenUI(),
    );
  }
}
