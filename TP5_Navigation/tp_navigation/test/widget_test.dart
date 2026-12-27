import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tp_navigation/main.dart';

void main() {
  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('route nommée /second puis retour', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tapText(tester, 'Ouvrir la deuxième page');
    expect(find.text('Deuxième page'), findsOneWidget);
    await tapText(tester, 'Retour');
    expect(find.text('Accueil'), findsOneWidget);
  });

  testWidgets("/third reçoit l'argument", (tester) async {
    await tester.pumpWidget(const MyApp());
    await tapText(tester, 'Ouvrir la troisième page');
    expect(find.text("Message envoyé par l'accueil"), findsOneWidget);
  });

  testWidgets('le drawer navigue entre les trois pages', (tester) async {
    await tester.pumpWidget(const MyApp());
    for (final (label, body) in [
      ('Paramètres', 'Page des paramètres'),
      ('À propos', 'Page à propos'),
      ('Accueil', 'Barre de navigation'),
    ]) {
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ListTile, label));
      await tester.pumpAndSettle();
      expect(find.text(body), findsOneWidget);
    }
  });

  testWidgets('les quatre onglets affichent leur page', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tapText(tester, 'Barre de navigation');
    for (final label in ['Recherche', 'Profil', 'Paramètres', 'Accueil']) {
      await tapText(tester, label);
      expect(find.text('Page $label'), findsOneWidget);
    }
  });

  testWidgets('chaque transition ouvre la deuxième page', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tapText(tester, 'Navigation simple et transitions');
    for (final label in [
      'a. MaterialPageRoute',
      'a. CupertinoPageRoute',
      'b. FadeTransition',
      'c. SlideTransition',
      'c. Slide (courbe + 600 ms)',
      'd. SharedAxis horizontal',
      'd. SharedAxis scaled',
      'd. SharedAxis vertical',
      'e. Sans animation',
    ]) {
      await tester.scrollUntilVisible(find.text(label), 100);
      await tapText(tester, label);
      expect(find.text('Deuxième page'), findsOneWidget);
      await tapText(tester, 'Retour');
    }
  });
}
