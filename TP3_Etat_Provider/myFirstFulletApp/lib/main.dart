import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home/home_shell.dart';
import 'navigation/app_routes.dart';
import 'provider/fav_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavModel(),
      child: MaterialApp(
        initialRoute: '/',
        routes: {'/': (context) => const HomeShell()},
        onGenerateRoute: onGenerateRoute,
      ),
    );
  }
}
