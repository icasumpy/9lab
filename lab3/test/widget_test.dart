// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:lab3/main.dart';

void main() {
  testWidgets('shows Dice title and two dice', (tester) async {
    await tester.pumpWidget(const DiceApp());

    expect(find.text('Dice'), findsOneWidget);
    expect(find.text('Roll Dice'), findsOneWidget);
    expect(find.byType(DiceImage), findsNWidgets(2));
  });

  testWidgets('rolling keeps both dice faces in range 1 to 6', (tester) async {
    await tester.pumpWidget(const DiceApp());

    await tester.tap(find.text('Roll Dice'));
    await tester.pump();

    final after = tester
        .widgetList<DiceImage>(find.byType(DiceImage))
        .map((dice) => dice.face)
        .toList();

    expect(after.length, 2);
    expect(after.every((face) => face >= 1 && face <= 6), isTrue);
  });
}
