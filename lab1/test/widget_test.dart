import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:lab1/main.dart';

void main() {
  testWidgets('shows the I Am Rich title and diamond asset', (tester) async {
    await tester.pumpWidget(const IAmRichApp());

    expect(find.text('I Am Rich'), findsOneWidget);

    final image = tester.widget<Image>(find.byType(Image));
    expect(
      (image.image as AssetImage).assetName,
      'assets/images/diamond.png',
    );
    expect(find.byType(Scaffold), findsOneWidget);
  });
}
