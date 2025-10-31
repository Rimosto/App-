import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/about_screen.dart';
import 'screens/gallery_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/sdg_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MiliaKitchenApp());
}

class MiliaKitchenApp extends StatelessWidget {
  const MiliaKitchenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Milia Kitchen',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/menu': (context) => const MenuScreen(),
        '/about': (context) => const AboutScreen(),
        '/gallery': (context) => const GalleryScreen(),
        '/contact': (context) => const ContactScreen(),
        '/sdg': (context) => const SDGScreen(),
      },
    );
  }
}