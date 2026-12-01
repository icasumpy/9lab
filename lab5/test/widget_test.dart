import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab5/main.dart';

void main() {
  testWidgets('shows seven xylophone keys', (tester) async {
    await tester.pumpWidget(const XylophoneApp());

    expect(find.byType(XylophonePage), findsOneWidget);
    expect(find.byType(TextButton), findsNWidgets(7));
  });
}
