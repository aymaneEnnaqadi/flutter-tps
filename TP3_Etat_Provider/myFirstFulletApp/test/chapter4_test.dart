import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_fullet_app/async/processed_data.dart';
import 'package:my_first_fullet_app/main.dart';

void main() {
  testWidgets('bottom bar switches to the form tab', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Formulaire'));
    await tester.pumpAndSettle();

    expect(find.text('Student Registration'), findsOneWidget);
  });

  testWidgets('empty form fails validation', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Formulaire'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Register'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Register'));
    await tester.pump();

    expect(find.text('Champ obligatoire'), findsWidgets);
  });

  testWidgets('drawer opens and selects a tab', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Async'));
    await tester.pumpAndSettle();

    expect(find.text('Programmation asynchrone'), findsOneWidget);
  });

  testWidgets('named route /second opens and pops', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Navigation'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.textContaining('/second'), 200);
    await tester.tap(find.textContaining('/second'));
    await tester.pumpAndSettle();
    expect(find.text('Deuxième écran'), findsOneWidget);

    await tester.tap(find.text('Retour'));
    await tester.pumpAndSettle();
    expect(find.text('Deuxième écran'), findsNothing);
  });

  test('async/await and .then() give the same result', () async {
    expect((await createProcessedData()).data, 'Données pour l\'ID 123');
    expect(
      (await createProcessedDataWithThen()).data,
      'Données pour l\'ID 123',
    );
  });

  test('broken disk throws an Exception', () {
    expect(loadIdFromBrokenDisk(), throwsException);
  });
}
