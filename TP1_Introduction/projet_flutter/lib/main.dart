import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'TP 1',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _languages = ['Python', 'Java', 'C++', 'C#', 'Javascript'];

  // Affiche la réponse dans la console et à l'écran
  void _handleButtonPress(BuildContext context, String language) {
    debugPrint('Réponse : $language');
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Réponse : $language')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Première Application Flutter')),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              // Application : texte bleu de taille 30, image et boutons
              const Text(
                'Bienvenue',
                style: TextStyle(color: Colors.blue, fontSize: 30),
              ),
              const SizedBox(height: 12),
              Image.asset('images/coding.jpg', width: 320),
              const SizedBox(height: 12),
              const Text('Quel est ton langage de programmation favori ?'),
              const SizedBox(height: 8),
              for (final language in _languages)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: ElevatedButton(
                    onPressed: () => _handleButtonPress(context, language),
                    child: Text(language),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
