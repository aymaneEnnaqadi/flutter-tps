# TPs Flutter

| Dossier | Projet | Contenu |
|---|---|---|
| `TP1_Introduction` | `basics`, `projet_flutter` | Bases de Dart, première application, `REPONSES.md` |
| `TP3_Etat_Provider` | `myFirstFulletApp` | StatefulWidget et Provider (onglet Accueil) |
| `TP4_Async` | `tp_synchronisation` | Future, Stream, FutureBuilder, StreamBuilder |
| `TP4-2_Async_BLoC` | `tp_synchronisation_bloc` | BLoC (Future) et Cubit (Stream) |
| `TP5_Navigation` | `tp_navigation` | Transitions, routes, Drawer, barre de navigation, `REPONSES.md` |
| `TP6_Firebase_Auth` | `firebase_app` | Inscription, connexion, déconnexion |
| `TP7_Firestore_RealtimeDB` | `atelier7_crud` | CRUD sur deux bases, règles, `RAPPORT.md` |

Chaque dossier contient un dossier `captures` avec des captures d'écran.

L'énoncé 4-2 nomme le projet `tp_synchronisation_BLoC`, mais Flutter refuse les majuscules : le projet s'appelle `tp_synchronisation_bloc`.

## Lancer un TP

Depuis le dossier du projet :

```
flutter pub get
flutter run -d chrome
```

Le TP 6 est configuré pour Android. Le fichier `google-services.json` n'est pas publié : ajouter celui de votre projet Firebase dans `TP6_Firebase_Auth/firebase_app/android/app/` avant de compiler.

## TP 7 : configuration Firebase (en cours)

1. Créer un projet dans la console Firebase, puis activer Firestore, Realtime Database et la connexion anonyme (Authentication).
2. Installer l'outil : `dart pub global activate flutterfire_cli`.
3. Dans `atelier7_crud`, lancer `flutterfire configure` et cocher Android et Web. Cela remplace le fichier provisoire `lib/firebase_options.dart`.
4. Publier `firestore.rules` et `database.rules.json` dans l'onglet Règles de chaque base.
5. Lancer l'application et faire les captures demandées. Pour obtenir `permission-denied` : `flutter run -d chrome --dart-define=SKIP_AUTH=true`.
6. Compléter « Difficultés rencontrées » dans `RAPPORT.md`.
7. Lancer `flutter clean`, puis compresser `atelier7_crud` en .zip.

## Tester sans projet Firebase

Dans `atelier7_crud` : `firebase emulators:start --project demo-atelier7`, puis lancer le TP 6 ou le TP 7 avec `-d chrome --dart-define=USE_EMULATOR=true`.

Lancer un seul TP à la fois dans une fenêtre de navigation privée neuve : une session déjà enregistrée empêche la connexion à l'émulateur d'authentification.

Les captures du TP 6 utilisent l'émulateur d'authentification local. Celles du TP 7 montrent seulement l'interface, sans base connectée : elles ne remplacent pas les captures demandées dans l'énoncé.
