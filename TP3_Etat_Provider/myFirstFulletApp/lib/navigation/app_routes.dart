import 'package:flutter/material.dart';

import 'screens.dart';

// Personnalisation de PageRouteBuilder : glissement depuis beginOffset
PageRouteBuilder buildPageRoute(Widget page, Offset beginOffset) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const curve = Curves.easeInOut;
      var tween = Tween(
        begin: beginOffset,
        end: Offset.zero,
      ).chain(CurveTween(curve: curve));
      var offsetAnimation = animation.drive(tween);

      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}

// onGenerateRoute : routes définies dynamiquement avec une logique personnalisée
Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case '/second':
      return buildPageRoute(
        const SecondScreen(),
        const Offset(1.0, 0.0),
      ); // Glissement depuis la droite
    case '/third':
      return buildPageRoute(
        const ThirdScreen(),
        const Offset(0.0, 1.0),
      ); // Glissement depuis le bas
    default:
      return null; // Retourne null si la route n'est pas prise en charge
  }
}
