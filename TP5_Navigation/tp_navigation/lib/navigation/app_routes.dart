import 'package:flutter/material.dart';

import '../screens/second_screen.dart';
import '../screens/third_screen.dart';

// PageRouteBuilder personnalisé : glissement depuis beginOffset
Route<void> buildSlideRoute(
  RouteSettings settings,
  Widget page,
  Offset beginOffset,
) {
  return PageRouteBuilder<void>(
    settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(
        begin: beginOffset,
        end: Offset.zero,
      ).chain(CurveTween(curve: Curves.easeInOut));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

// Appelée pour toute route absente de MaterialApp.routes
Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/second':
      return PageRouteBuilder<void>(
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) =>
            const SecondScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 600),
      );
    case '/third':
      final message = settings.arguments as String?; // Argument facultatif
      return buildSlideRoute(
        settings,
        ThirdScreen(message: message),
        const Offset(0.0, 1.0), // Depuis le bas
      );
    default:
      return null;
  }
}
