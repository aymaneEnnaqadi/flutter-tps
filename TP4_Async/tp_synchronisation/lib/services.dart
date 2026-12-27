import 'dart:async';

class FakeDatabase {
  const FakeDatabase({this.simulateError = false});

  // Si vrai, les deux opérations échouent (pour tester l'état "échec")
  final bool simulateError;

  // Simule une opération asynchrone pour récupérer les données utilisateur
  Future<Map<String, String>> fetchUserData() async {
    await Future.delayed(const Duration(seconds: 2)); // Simule un délai
    if (simulateError) {
      throw Exception('utilisateur introuvable');
    }
    return {'id': '123', 'name': 'John Doe', 'email': 'john.doe@example.com'};
  }

  // Simule un flux de notifications
  Stream<String> fetchNotifications() async* {
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(
        const Duration(seconds: 1),
      ); // Simule un délai entre chaque notification
      if (simulateError && i == 3) {
        throw Exception('connexion au flux perdue');
      }
      yield 'Notification $i';
    }
  }
}
