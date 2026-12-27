import 'package:flutter/material.dart';

/// Validateurs partagés par les formulaires.
String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) return 'Veuillez saisir un nom';
  return null;
}

String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty || !email.contains('@')) return 'Email invalide';
  return null;
}

/// Données saisies dans la boîte de dialogue.
class UserInput {
  const UserInput(this.name, this.email);
  final String name;
  final String email;
}

/// Affiche la boîte de dialogue de modification.
/// Retourne null si l'utilisateur annule.
Future<UserInput?> showUserDialog(
  BuildContext context, {
  String name = '',
  String email = '',
}) {
  return showDialog<UserInput>(
    context: context,
    builder: (_) => _UserDialog(name: name, email: email),
  );
}

/// Exercice 3 : demande confirmation avant une suppression.
/// Retourne true seulement si l'utilisateur choisit "Supprimer".
Future<bool> confirmDelete(BuildContext context, String name) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Confirmer la suppression'),
      content: Text('Supprimer « $name » ? Cette action est définitive.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Supprimer'),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

class _UserDialog extends StatefulWidget {
  const _UserDialog({required this.name, required this.email});
  final String name;
  final String email;
  @override
  State<_UserDialog> createState() => _UserDialogState();
}

class _UserDialogState extends State<_UserDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController = TextEditingController(
    text: widget.name,
  );
  late final TextEditingController _emailController = TextEditingController(
    text: widget.email,
  );
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      UserInput(_nameController.text.trim(), _emailController.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Modifier l'utilisateur"),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        ElevatedButton(onPressed: _submit, child: const Text('Mettre à jour')),
      ],
    );
  }
}
