import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import '../services/realtime_service.dart';
import '../widgets/user_dialog.dart';

/// Page Realtime Database : même interface, autre moteur de données.
class RealtimePage extends StatefulWidget {
  const RealtimePage({super.key});
  @override
  State<RealtimePage> createState() => _RealtimePageState();
}

class _RealtimePageState extends State<RealtimePage> {
  final _realtimeService = RealtimeService();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  // Créé ici et non dans build() : évite de se réabonner à chaque affichage.
  late final Stream<DatabaseEvent> _users = _realtimeService.usersStream();
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // Retourne true si l'action a réussi.
  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
      return true;
    } on FirebaseException catch (e) {
      if (!mounted) return false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Erreur Realtime Database (${e.code}) : ${e.message ?? ''}',
          ),
        ),
      );
      return false;
    }
  }

  // CREATE
  Future<void> _addUser() async {
    if (!_formKey.currentState!.validate()) return;
    final Map<String, dynamic> data = {
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'createdAt': ServerValue.timestamp,
    };
    final added = await _run(() => _realtimeService.createUser(data));
    if (!added || !mounted) return; // en cas d'échec, la saisie est conservée
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
  }

  // UPDATE
  Future<void> _editUser(String userId, Map<String, dynamic> user) async {
    final result = await showUserDialog(
      context,
      name: user['name'] as String? ?? '',
      email: user['email'] as String? ?? '',
    );
    if (result == null) return;
    await _run(
      () => _realtimeService.updateUser(userId, {
        'name': result.name,
        'email': result.email,
      }),
    );
  }

  // DELETE
  Future<void> _deleteUser(String userId, String name) async {
    if (!await confirmDelete(context, name)) return;
    await _run(() => _realtimeService.deleteUser(userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Realtime Database : utilisateurs')),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(labelText: 'Nom'),
                    validator: validateName,
                  ),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(labelText: 'Email'),
                    keyboardType: TextInputType.emailAddress,
                    validator: validateEmail,
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _addUser,
                    child: const Text('Ajouter'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: StreamBuilder<DatabaseEvent>(
                stream: _users,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Erreur : ${snapshot.error}'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  // Chaque enfant de /users est un utilisateur (clé = identifiant).
                  final users = snapshot.data?.snapshot.children.toList() ?? [];
                  if (users.isEmpty) {
                    return const Center(child: Text('Aucun utilisateur.'));
                  }
                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final node = users[index];
                      final userId = node.key!;
                      final user = Map<String, dynamic>.from(node.value as Map);
                      return ListTile(
                        title: Text(user['name'] as String? ?? 'Sans nom'),
                        subtitle: Text(
                          user['email'] as String? ?? 'Sans email',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => _editUser(userId, user),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _deleteUser(
                                userId,
                                user['name'] as String? ?? 'Sans nom',
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
