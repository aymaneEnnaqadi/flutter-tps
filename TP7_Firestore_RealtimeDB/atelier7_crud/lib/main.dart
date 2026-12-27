import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'pages/home_page.dart';
import 'pages/realtime_page.dart';

// --dart-define=USE_EMULATOR=true : utilise les émulateurs Firebase locaux.
const _useEmulator = bool.fromEnvironment('USE_EMULATOR');
// --dart-define=SKIP_AUTH=true : test H.5 étape 1 (permission-denied attendu).
const _skipAuth = bool.fromEnvironment('SKIP_AUTH');

Future<void> main() async {
  // Indispensable avant tout appel asynchrone dans main().
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  if (_useEmulator) {
    await FirebaseAuth.instance.useAuthEmulator('127.0.0.1', 9099);
    FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 8080);
    FirebaseDatabase.instance.useDatabaseEmulator('127.0.0.1', 9000);
  }

  // Connexion anonyme : request.auth n'est plus null pour les règles.
  final auth = FirebaseAuth.instance;
  if (_skipAuth) {
    await auth.signOut();
  } else if (auth.currentUser == null) {
    try {
      await auth.signInAnonymously();
    } on FirebaseAuthException catch (e) {
      // L'application démarre quand même : les listes afficheront l'erreur.
      debugPrint('Connexion anonyme impossible (${e.code}) : ${e.message}');
    }
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Atelier 7 : CRUD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const RootPage(),
    );
  }
}

/// Barre de navigation en bas : une page par base de données.
class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack garde l'état des deux pages quand on change d'onglet.
      body: IndexedStack(
        index: _index,
        children: const [HomePage(), RealtimePage()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.storage),
            label: 'Firestore',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.bolt), label: 'Realtime DB'),
        ],
      ),
    );
  }
}
