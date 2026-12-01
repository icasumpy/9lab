import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const IAmRichApp());
}

class IAmRichApp extends StatelessWidget {
  const IAmRichApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I Am Rich',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF8A00)),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFF8A00),
          foregroundColor: Colors.black,
          centerTitle: true,
        ),
      ),
      home: const IAmRichPage(),
    );
  }
}

class IAmRichPage extends StatelessWidget {
  const IAmRichPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('I Am Rich'),
      ),
      backgroundColor: const Color(0xFFFFF8FF),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final imageWidth = constraints.maxWidth * 0.8;
          final imageHeight = math.min(
            constraints.maxHeight * 0.55,
            imageWidth * 0.75,
          );

          return Center(
            child: Image.asset(
              'assets/images/diamond.png',
              width: imageWidth,
              height: imageHeight,
              fit: BoxFit.contain,
              semanticLabel: 'Blue diamond',
            ),
          );
        },
      ),
    );
  }
}
