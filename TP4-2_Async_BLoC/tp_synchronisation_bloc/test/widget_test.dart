import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_synchronisation_bloc/data/sync_repository.dart';
import 'package:tp_synchronisation_bloc/main.dart';

// Dépôt contrôlé par le test : aucun délai, aucune erreur aléatoire
class TestRepository implements SyncRepository {
  bool fail = false;
  int userCalls = 0;
  StreamController<String> controller = StreamController<String>();

  @override
  Future<Map<String, String>> getUser() async {
    userCalls++;
    if (fail) throw Exception('panne');
    return {'id': '1', 'name': 'Sara', 'email': 'sara@example.com'};
  }

  @override
  Stream<String> notifications() => controller.stream;
}

void main() {
  testWidgets('utilisateur : succès, puis échec après « Rafraîchir »', (
    tester,
  ) async {
    final repo = TestRepository();
    await tester.pumpWidget(MyApp(repository: repo));
    await tester.pumpAndSettle();
    expect(find.text('Sara'), findsOneWidget);

    repo.fail = true;
    await tester.tap(find.text('Rafraîchir user'));
    await tester.pumpAndSettle();
    expect(repo.userCalls, 2);
    expect(find.textContaining('Erreur : Exception: panne'), findsOneWidget);
  });

  testWidgets('notifications : réception, puis fin du flux', (tester) async {
    final repo = TestRepository();
    await tester.pumpWidget(MyApp(repository: repo));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Démarrer'));
    await tester.pump();
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    repo.controller.add('Message A');
    await tester.pump();
    await tester.pump();
    expect(find.text('Message A'), findsOneWidget);

    unawaited(repo.controller.close());
    await tester.pumpAndSettle();
    expect(find.text('Flux terminé.'), findsOneWidget);
  });

  testWidgets("notifications : erreur, puis arrêt manuel", (tester) async {
    final repo = TestRepository();
    await tester.pumpWidget(MyApp(repository: repo));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Démarrer'));
    repo.controller.addError(Exception('coupure'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Erreur stream'), findsOneWidget);

    repo.controller = StreamController<String>();
    await tester.tap(find.text('Démarrer'));
    await tester.pump();
    await tester.tap(find.text('Arrêter'));
    await tester.pumpAndSettle();
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(repo.controller.hasListener, isFalse);
  });
}
