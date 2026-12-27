import 'package:flutter/material.dart';

import 'data/fake_database.dart';
import 'data/sync_repository.dart';
import 'home/home_screen.dart';

void main() {
  runApp(MyApp(repository: FakeSyncRepository(FakeDatabase())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final SyncRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Synchronisation TP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(repository: repository),
    );
  }
}
