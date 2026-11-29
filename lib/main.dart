import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'data/user_data.dart';
import 'screens/splash_page.dart';

void main() {
  runApp(const LangitKitaApp());
}

class LangitKitaApp extends StatelessWidget {
  const LangitKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: namaApp,
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const SplashPage(),
    );
  }
}
