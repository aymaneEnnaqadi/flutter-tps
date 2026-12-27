// CONFIGURATION PROVISOIRE : à remplacer en lançant `flutterfire configure`.
// Ces valeurs fictives ne fonctionnent qu'avec les émulateurs Firebase locaux
// (flutter run -d chrome --dart-define=USE_EMULATOR=true).
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => const FirebaseOptions(
    apiKey: 'demo-key',
    appId: '1:000000000000:web:0000000000000000000000',
    messagingSenderId: '000000000000',
    projectId: 'demo-atelier7',
    authDomain: 'localhost',
    databaseURL: 'http://127.0.0.1:9000?ns=demo-atelier7',
  );
}
