import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'utils/app_colors.dart';

void main() {
  runApp(const MomenKitaApp());
}

class MomenKitaApp extends StatelessWidget {
  const MomenKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MomenKita Invitation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Georgia',
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}