import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_flutter/main.dart';

void main() {
  testWidgets('texte bleu, image et bouton', (tester) async {
    await tester.pumpWidget(const MyApp());
    final style = tester.widget<Text>(find.text('Bienvenue')).style!;
    expect(style.color, Colors.blue);
    expect(style.fontSize, 30);
    expect(find.byType(Image), findsOneWidget);
    await tester.tap(find.text('Java'));
    await tester.pump();
    expect(find.text('Réponse : Java'), findsOneWidget);
  });
}
