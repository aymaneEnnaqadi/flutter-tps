import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../services/firestore_service.dart';
import '../widgets/user_dialog.dart';

/// Page Cloud Firestore : formulaire d'ajout + liste en temps réel.
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _firestoreService = FirestoreService();
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _searchController = TextEditingController();
  // Créé ici et non dans build() : évite de se réabonner à chaque affichage.
  late Stream<QuerySnapshot<Map<String, dynamic>>> _users = _firestoreService
      .usersStream();
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  // Exécute une action Firestore et affiche l'erreur éventuelle
  // (par exemple permission-denied si les règles refusent l'accès).
  // Retourne true si l'action a réussi.
  Future<bool> _run(Future<void> Function() action) async {
    try {
      await action();
      return true;
    } on FirebaseException catch (e) {
      if (!mounted) return false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur Firestore (${e.code}) : ${e.message ?? ''}'),
        ),
      );
      return false;
    }
  }

  // Exercice 2 : recherche par début de nom
  void _search(String text) {
    final prefix = text.trim();
    setState(() {
      _users = prefix.isEmpty
          ? _firestoreService.usersStream()
          : _firestoreService.searchUsersStream(prefix);
    });
  }

  // CREATE
  Future<void> _addUser() async {
    if (!_formKey.currentState!.validate()) return;
    final Map<String, dynamic> data = {
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    };
    final added = await _run(
      () => _firestoreService.createUser(_firestoreService.uid(), data),
    );
    if (!added || !mounted) return; // en cas d'échec, la saisie est conservée
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear(); // vide les champs et les messages d'erreur
  }

  // UPDATE
  Future<void> _editUser(String userId, Map<String, dynamic> user) async {
    final result = await showUserDialog(
      context,
      name: user['name'] as String? ?? '',
      email: user['email'] as String? ?? '',
    );
    if (result == null) return; // l'utilisateur a annulé
    await _run(
      () => _firestoreService.updateUser(userId, {
        'name': result.name,
        'email': result.email,
      }),
    );
  }

  // DELETE
  Future<void> _deleteUser(String userId, String name) async {
    if (!await confirmDelete(context, name)) return;
    await _run(() => _firestoreService.deleteUser(userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cloud Firestore : utilisateurs')),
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
            TextField(
              controller: _searchController,
              onChanged: _search,
              decoration: const InputDecoration(
                labelText: 'Rechercher par début de nom',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            // READ en temps réel : la liste se met à jour toute seule.
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _users,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Erreur : ${snapshot.error}'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final users = snapshot.data?.docs ?? [];
                  if (users.isEmpty) {
                    return const Center(child: Text('Aucun utilisateur.'));
                  }
                  return ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final doc = users[index];
                      final user = doc.data();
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
                              onPressed: () => _editUser(doc.id, user),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _deleteUser(
                                doc.id,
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
