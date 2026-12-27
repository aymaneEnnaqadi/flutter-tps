import 'package:flutter/material.dart';

import 'navigation/app_routes.dart';
import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TP Navigation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      initialRoute: '/',
      // Exemple 1 : routes statiques, définies à l'avance (clé -> écran)
      routes: {
        '/': (context) => const HomeScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/about': (context) => const AboutScreen(),
      },
      // Exemple 2 : /second et /third, avec transitions et arguments
      onGenerateRoute: onGenerateRoute,
    );
  }
}
