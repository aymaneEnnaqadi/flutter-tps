import 'package:flutter/material.dart';

import '../widgets/app_drawer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos')),
      drawer: const AppDrawer(),
      body: const Center(child: Text('Page à propos')),
    );
  }
}
