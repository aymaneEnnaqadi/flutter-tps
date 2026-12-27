import 'package:flutter/material.dart';

class StudentRegistrationForm extends StatefulWidget {
  const StudentRegistrationForm({super.key});

  @override
  State<StudentRegistrationForm> createState() =>
      _StudentRegistrationFormState();
}

class _StudentRegistrationFormState extends State<StudentRegistrationForm> {
  // Clé globale : permet d'accéder à l'état du Form (validate, save, reset)
  final _formKey = GlobalKey<FormState>();
  String _gender = 'Male';
  final List<String> _hobbies = ['Cricket', 'Football', 'Chess'];
  final List<String> _selectedHobbies = [];
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Champ obligatoire' : null;

  String? _validateEmail(String? value) {
    if (_required(value) != null) return 'Champ obligatoire';
    return value!.contains('@') ? null : 'Email invalide';
  }

  String? _validatePassword(String? value) {
    if (_required(value) != null) return 'Champ obligatoire';
    return value!.length >= 6 ? null : '6 caractères minimum';
  }

  void _register() {
    // validate() renvoie true si tous les champs sont valides
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState!.save();
      final name = '${_firstNameController.text} ${_lastNameController.text}';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Form is valid : $name, $_gender, '
            'hobbies: ${_selectedHobbies.join(', ')}',
          ),
        ),
      );
    }
  }

  void _reset() {
    // reset() vide les champs du formulaire
    _formKey.currentState!.reset();
    _firstNameController.clear();
    _lastNameController.clear();
    _emailController.clear();
    _phoneController.clear();
    _cityController.clear();
    _passwordController.clear();
    setState(() {
      _gender = 'Male';
      _selectedHobbies.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Student Registration',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _firstNameController,
                    validator: _required,
                    decoration: const InputDecoration(
                      labelText: 'First Name',
                      hintText: 'Enter your first name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: TextFormField(
                    controller: _lastNameController,
                    validator: _required,
                    decoration: const InputDecoration(
                      labelText: 'Last Name',
                      hintText: 'Enter your last name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _emailController,
                    validator: _validateEmail,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      hintText: 'Enter your email address',
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: TextFormField(
                    controller: _phoneController,
                    validator: _required,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Phone',
                      border: OutlineInputBorder(),
                      hintText: 'Enter your phone number',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _cityController,
              validator: _required,
              decoration: const InputDecoration(
                labelText: 'City',
                border: OutlineInputBorder(),
                hintText: 'Enter your city',
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Gender',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // Depuis Flutter 3.35 : RadioGroup gère groupValue et onChanged
            RadioGroup<String>(
              groupValue: _gender,
              onChanged: (value) {
                setState(() {
                  _gender = value!;
                });
              },
              child: const Row(
                children: [
                  Expanded(
                    child: ListTile(
                      title: Text('Male'),
                      leading: Radio<String>(value: 'Male'),
                    ),
                  ),
                  Expanded(
                    child: ListTile(
                      title: Text('Female'),
                      leading: Radio<String>(value: 'Female'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Hobbies Checkbox
            const Text(
              'Hobbies',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Column(
              children: _hobbies.map((hobby) {
                return CheckboxListTile(
                  title: Text(hobby),
                  value: _selectedHobbies.contains(hobby),
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        _selectedHobbies.add(hobby);
                      } else {
                        _selectedHobbies.remove(hobby);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _passwordController,
              validator: _validatePassword,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
                hintText: 'Enter your password',
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: _register,
                    child: const Text('Register'),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(onPressed: _reset, child: const Text('Reset')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
