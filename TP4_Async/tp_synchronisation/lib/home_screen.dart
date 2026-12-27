import 'package:flutter/material.dart';
import 'package:tp_synchronisation/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Le Future et le Stream sont créés une seule fois par chargement, et non
  // dans build() : sinon chaque reconstruction relancerait les opérations.
  late Future<Map<String, String>> _userData;
  late Stream<String> _notifications;

  @override
  void initState() {
    super.initState();
    _load(simulateError: false);
  }

  void _load({required bool simulateError}) {
    final fakeDatabase = FakeDatabase(simulateError: simulateError);
    _userData = fakeDatabase.fetchUserData();
    _notifications = fakeDatabase.fetchNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Synchronisation TP')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Utilisateur :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            FutureBuilder<Map<String, String>>(
              future: _userData,
              // snapshot représente l'état de l'opération asynchrone
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator(); // Chargement
                } else if (snapshot.hasError) {
                  return Text('Erreur : ${snapshot.error}'); // Échec
                } else if (snapshot.hasData) {
                  final userData = snapshot.data!; // Succès
                  return Text(
                    'Nom : ${userData['name']}\nEmail : ${userData['email']}',
                    style: const TextStyle(fontSize: 16),
                  );
                } else {
                  return const Text('Aucune donnée disponible.');
                }
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Notifications :',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: StreamBuilder<String>(
                stream: _notifications,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Text('En attente de notifications...');
                  } else if (snapshot.hasError) {
                    return Text('Erreur : ${snapshot.error}');
                  } else if (snapshot.hasData) {
                    return ListTile(
                      title: Text(snapshot.data!),
                      leading: const Icon(Icons.notification_important),
                    );
                  } else {
                    return const Text('Aucune notification.');
                  }
                },
              ),
            ),
            Wrap(
              spacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => _load(simulateError: false)),
                  child: const Text('Recharger'),
                ),
                OutlinedButton(
                  onPressed: () => setState(() => _load(simulateError: true)),
                  child: const Text('Simuler une erreur'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
