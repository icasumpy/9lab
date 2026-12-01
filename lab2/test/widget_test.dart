import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab2/main.dart';

void main() {
  testWidgets('shows MiCard profile and contact details', (tester) async {
    await tester.pumpWidget(const MiCardApp());

    expect(find.text('ThinkPad Eu'), findsOneWidget);
    expect(find.text('FLUTTER DEVELOPER'), findsOneWidget);
    expect(find.text('+84 394 281 107'), findsOneWidget);
    expect(find.text('flutter.developer@gmail.com'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsOneWidget);
  });
}
