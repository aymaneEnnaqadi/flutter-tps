import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';
import 'navigation_bar_screen.dart';
import 'transitions_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _push(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accueil')),
      drawer: const AppDrawer(),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.animation),
            title: const Text('Navigation simple et transitions'),
            subtitle: const Text('Navigator.push, PageRouteBuilder'),
            onTap: () => _push(context, const TransitionsScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.looks_two),
            title: const Text('Ouvrir la deuxième page'),
            subtitle: const Text("Route nommée '/second' (fondu)"),
            onTap: () => Navigator.pushNamed(context, '/second'),
          ),
          ListTile(
            leading: const Icon(Icons.looks_3),
            title: const Text('Ouvrir la troisième page'),
            subtitle: const Text("Route nommée '/third' avec argument"),
            onTap: () => Navigator.pushNamed(
              context,
              '/third',
              arguments: "Message envoyé par l'accueil",
            ),
          ),
          ListTile(
            leading: const Icon(Icons.tab),
            title: const Text('Barre de navigation'),
            subtitle: const Text('BottomNavigationBar à quatre onglets'),
            onTap: () => _push(context, const NavigationBarScreen()),
          ),
        ],
      ),
    );
  }
}
