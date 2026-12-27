import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_fullet_app/main.dart';

void main() {
  testWidgets('stateful star toggles its own count', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('41'), findsNWidgets(3));

    await tester.tap(find.byIcon(Icons.star_border).first);
    await tester.pump();

    expect(find.text('42'), findsOneWidget);
    expect(find.text('41'), findsNWidgets(2));
  });

  testWidgets('provider stars share one count', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.star_border).at(1));
    await tester.pump();

    expect(find.text('42'), findsNWidgets(2));
    expect(find.text('41'), findsOneWidget);
  });
}
