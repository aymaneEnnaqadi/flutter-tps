import 'dart:async';
import 'dart:math';

class FakeDatabase {
  // Un générateur peut être fourni pour rendre les tests prévisibles
  FakeDatabase([Random? random]) : _rng = random ?? Random();

  final Random _rng;

  // Simule une requête HTTP pour récupérer un utilisateur
  Future<Map<String, String>> fetchUserData() async {
    await Future.delayed(const Duration(seconds: 2));
    // 25 % de chance d'erreur pour illustrer la gestion d'état
    if (_rng.nextInt(4) == 0) {
      throw Exception('Serveur indisponible (503). Réessayez.');
    }
    return {'id': '123', 'name': 'John Doe', 'email': 'john.doe@example.com'};
  }

  // Simule un flux de notifications (1/s pendant 5 s)
  Stream<String> fetchNotifications() async* {
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(const Duration(seconds: 1));
      // 20 % de chance d'erreur en milieu de flux
      if (i == 3 && _rng.nextInt(5) == 0) {
        throw Exception('Erreur de streaming (perte réseau).');
      }
      yield 'Notification $i';
    }
  }
}
