import 'package:flutter/material.dart';

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  int _currentIndex = 0; // Onglet actif

  static const List<Widget> _pages = [
    AccueilPage(),
    RecherchePage(),
    ProfilPage(),
    ParametresPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Barre de navigation')),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        // Avec 4 onglets, le type par défaut (shifting) masque les libellés
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Paramètres',
          ),
        ],
      ),
    );
  }
}

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Page Accueil', style: TextStyle(fontSize: 24)),
    );
  }
}

class RecherchePage extends StatelessWidget {
  const RecherchePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Page Recherche', style: TextStyle(fontSize: 24)),
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Page Profil', style: TextStyle(fontSize: 24)),
    );
  }
}

// Question 4 : quatrième page
class ParametresPage extends StatelessWidget {
  const ParametresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Page Paramètres', style: TextStyle(fontSize: 24)),
    );
  }
}
