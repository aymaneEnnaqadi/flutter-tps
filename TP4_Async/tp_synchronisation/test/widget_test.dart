import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_synchronisation/main.dart';

void main() {
  testWidgets('chargement, puis succès du Future et du Stream', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('En attente de notifications...'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Notification 1'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(find.textContaining('John Doe'), findsOneWidget);
    for (var i = 0; i < 3; i++) {
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
    }
    expect(find.text('Notification 5'), findsOneWidget);
  });

  testWidgets("l'état d'erreur est affiché", (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Simuler une erreur'));
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
    }
    expect(find.textContaining('utilisateur introuvable'), findsOneWidget);
    expect(find.textContaining('connexion au flux perdue'), findsOneWidget);
  });
}
