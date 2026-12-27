import 'package:atelier7_crud/widgets/user_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpButton(
    WidgetTester tester,
    Future<void> Function(BuildContext) onPressed,
  ) => tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => ElevatedButton(
          onPressed: () => onPressed(context),
          child: const Text('ouvrir'),
        ),
      ),
    ),
  );

  test('validateurs', () {
    expect(validateName('  '), 'Veuillez saisir un nom');
    expect(validateName('Sara'), isNull);
    expect(validateEmail('sara'), 'Email invalide');
    expect(validateEmail('sara@exemple.ma'), isNull);
  });

  testWidgets('la modification refuse un email invalide', (tester) async {
    UserInput? result;
    await pumpButton(tester, (context) async {
      result = await showUserDialog(context, name: 'Sara', email: 'a@b.ma');
    });
    await tester.tap(find.text('ouvrir'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).last, 'invalide');
    await tester.tap(find.text('Mettre à jour'));
    await tester.pumpAndSettle();
    expect(find.text('Email invalide'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).last, 'sara@emsi.ma');
    await tester.tap(find.text('Mettre à jour'));
    await tester.pumpAndSettle();
    expect(result?.email, 'sara@emsi.ma');
  });

  testWidgets('la suppression demande confirmation', (tester) async {
    bool? confirmed;
    await pumpButton(tester, (context) async {
      confirmed = await confirmDelete(context, 'Sara');
    });
    for (final (label, expected) in [('Annuler', false), ('Supprimer', true)]) {
      await tester.tap(find.text('ouvrir'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(confirmed, expected);
    }
  });
}
