import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MagicEightBallApp());
}

class MagicEightBallApp extends StatelessWidget {
  const MagicEightBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magic 8 Ball',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const MagicEightBallPage(),
    );
  }
}

class MagicEightBallPage extends StatefulWidget {
  const MagicEightBallPage({super.key});

  @override
  State<MagicEightBallPage> createState() => _MagicEightBallPageState();
}

class _MagicEightBallPageState extends State<MagicEightBallPage> {
  final Random random = Random();

  int answerIndex = 0;

  static const List<String> answers = [
    'Ask\nAgain',
    'Yes',
    'No',
    'Try\nAgain',
    'Most\nLikely',
    'Unlikely',
  ];

  void askBall() {
    setState(() {
      answerIndex = random.nextInt(answers.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFEDE2F7),
        foregroundColor: Colors.black,
        surfaceTintColor: const Color(0xFFEDE2F7),
        elevation: 0,
        titleSpacing: 16,
        title: const Text(
          'Ask Me Anything',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final ballSize = constraints.maxWidth < 480
                ? constraints.maxWidth * 0.64
                : 300.0;

            return Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: constraints.maxWidth * 0.08,
                  vertical: 24,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: askBall,
                      child: SizedBox(
                        width: ballSize,
                        height: ballSize,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/magic_ball.png',
                              width: ballSize,
                              height: ballSize,
                              fit: BoxFit.contain,
                            ),
                            Positioned(
                              top: ballSize * 0.40,
                              child: SizedBox(
                                width: ballSize * 0.30,
                                height: ballSize * 0.30,
                                child: Center(
                                  child: Text(
                                    answers[answerIndex],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFF8DAFD8),
                                      fontSize: ballSize * 0.045,
                                      fontWeight: FontWeight.w800,
                                      height: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: askBall,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7E57C2),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Ask Ball',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
