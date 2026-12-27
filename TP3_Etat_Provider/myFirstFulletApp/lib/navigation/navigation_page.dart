import 'package:animations/animations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'screens.dart';

class NavigationPage extends StatelessWidget {
  const NavigationPage({super.key});

  // a. Transition par défaut (Material / Cupertino)
  Route _material() =>
      MaterialPageRoute(builder: (context) => const SecondScreen());

  Route _cupertino() =>
      CupertinoPageRoute(builder: (context) => const SecondScreen());

  // b. Transition personnalisée : fondu
  Route _fade() => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const SecondScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      // Utilise la transition de fondu
      return FadeTransition(opacity: animation, child: child);
    },
  );

  // c. Animation de glissement
  Route _slide() => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const SecondScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: animation.drive(
          Tween(begin: const Offset(0.0, 1.0), end: Offset.zero),
        ),
        child: child,
      );
    },
  );

  // c. Glissement avec courbe et durée modifiées
  Route _slideCurved() => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const SecondScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0); // Part depuis la droite
      const end = Offset.zero; // Arrive à sa position finale
      const curve = Curves.easeInOutBack;

      // Modifier la vitesse de l'animation
      final adjustedAnimation = CurvedAnimation(
        parent: animation,
        curve: const Interval(0.0, 1.0, curve: curve),
      );

      var tween = Tween(begin: begin, end: end);
      var offsetAnimation = adjustedAnimation.drive(tween);

      return SlideTransition(position: offsetAnimation, child: child);
    },
    transitionDuration: const Duration(
      milliseconds: 600,
    ), // Vitesse de transition globale
  );

  // d. Bibliothèque animations : SharedAxis
  Route _sharedAxis(SharedAxisTransitionType type) => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const SecondScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SharedAxisTransition(
        animation: animation,
        secondaryAnimation: secondaryAnimation,
        transitionType: type,
        child: child,
      );
    },
  );

  // e. Transition sans animation
  Route _none() => PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const SecondScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return child; // Pas d'animation
    },
  );

  @override
  Widget build(BuildContext context) {
    Widget push(String label, Route Function() route) => ListTile(
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.push(context, route()),
    );

    Widget header(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );

    return ListView(
      children: [
        header('Navigation : Navigator.push'),
        push('a. MaterialPageRoute', _material),
        push('a. CupertinoPageRoute', _cupertino),
        push('b. FadeTransition', _fade),
        push('c. SlideTransition', _slide),
        push('c. Slide (courbe + 600 ms)', _slideCurved),
        push(
          'd. SharedAxis horizontal',
          () => _sharedAxis(SharedAxisTransitionType.horizontal),
        ),
        push(
          'd. SharedAxis scaled',
          () => _sharedAxis(SharedAxisTransitionType.scaled),
        ),
        push(
          'd. SharedAxis vertical',
          () => _sharedAxis(SharedAxisTransitionType.vertical),
        ),
        push('e. Sans animation', _none),
        header('Routage : Navigator.pushNamed'),
        ListTile(
          title: const Text("/second (glisse depuis la droite)"),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed(context, '/second'),
        ),
        ListTile(
          title: const Text('/third (glisse depuis le bas)'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed(context, '/third'),
        ),
      ],
    );
  }
}
