import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab6/main.dart';

void main() {
  testWidgets('shows quiz question and answer buttons', (tester) async {
    await tester.pumpWidget(const QuizzlerApp());

    expect(find.text('Việt Nam có đường biên giới với Campuchia.'), findsOneWidget);
    expect(find.text('Đúng'), findsOneWidget);
    expect(find.text('Sai'), findsOneWidget);
  });

  testWidgets('correct answer adds a green check icon', (tester) async {
    await tester.pumpWidget(const QuizzlerApp());

    await tester.tap(find.text('Đúng'));
    await tester.pump();

    expect(find.byIcon(Icons.check), findsOneWidget);
  });
}
