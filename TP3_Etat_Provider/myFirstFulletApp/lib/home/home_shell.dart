import 'package:flutter/material.dart';

import '../async/async_page.dart';
import '../form/student_registration_form.dart';
import '../navigation/navigation_page.dart';
import '../provider/fav_provider_view.dart';
import '../stateful/fav_stateful.dart';

class FavDemoPage extends StatelessWidget {
  const FavDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('StatefulWidget'),
          FavWidget(),
          SizedBox(height: 24),
          Text('Provider (état partagé)'),
          FavWidgetProvider(),
          FavWidgetProvider(),
        ],
      ),
    );
  }
}

// Écran d'accueil : Drawer (menu latéral) + BottomNavigationBar
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const _titles = [
    'Widget à état - Exemple',
    'Boutons, champs de texte',
    'Programmation asynchrone',
    'Navigation et routage',
  ];

  static const _pages = [
    FavDemoPage(),
    StudentRegistrationForm(),
    AsyncPage(),
    NavigationPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _drawerItem(IconData icon, String label, int index) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: _selectedIndex == index,
      onTap: () {
        _onItemTapped(index);
        Navigator.pop(context); // Fermer le drawer
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Chapitre 4',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            _drawerItem(Icons.home, 'Accueil', 0),
            _drawerItem(Icons.edit_note, 'Formulaire', 1),
            _drawerItem(Icons.hourglass_empty, 'Async', 2),
            _drawerItem(Icons.alt_route, 'Navigation', 3),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text('Route /second'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/second');
              },
            ),
            ListTile(
              leading: const Icon(Icons.looks_3),
              title: const Text('Route /third'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/third');
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note),
            label: 'Formulaire',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.hourglass_empty),
            label: 'Async',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.alt_route),
            label: 'Navigation',
          ),
        ],
      ),
    );
  }
}
