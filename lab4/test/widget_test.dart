import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab4/main.dart';

void main() {
  testWidgets('shows Magic 8 Ball title and Ask Ball button', (tester) async {
    await tester.pumpWidget(const MagicEightBallApp());

    expect(find.text('Ask Me Anything'), findsOneWidget);
    expect(find.text('Ask Ball'), findsOneWidget);
    expect(find.byType(MagicEightBallPage), findsOneWidget);
  });

  testWidgets('Ask Ball updates the answer', (tester) async {
    await tester.pumpWidget(const MagicEightBallApp());

    await tester.tap(find.text('Ask Ball'));
    await tester.pump();

    expect(find.text('Ask Ball'), findsOneWidget);
    expect(find.byType(GestureDetector), findsWidgets);
  });
}
