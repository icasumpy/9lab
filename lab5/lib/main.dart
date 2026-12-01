import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Xylophone',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),
      home: const XylophonePage(),
    );
  }
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  final AudioPlayer player = AudioPlayer();

  static const List<Color> keyColors = [
    Color(0xFFFF5252),
    Color(0xFFFF9800),
    Color(0xFFFFEB3B),
    Color(0xFF4CAF50),
    Color(0xFF009688),
    Color(0xFF2196F3),
    Color(0xFF9C27B0),
  ];

  Future<void> playSound(int noteNumber) async {
    await player.stop();
    await player.play(
      AssetSource('note$noteNumber.wav'),
    );
  }

  Widget buildKey(int noteNumber, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: TextButton(
          onPressed: () => playSound(noteNumber),
          style: TextButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.transparent,
            padding: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(40)),
            ),
            overlayColor: Colors.white24,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildKey(1, keyColors[0]),
              const SizedBox(height: 8),
              buildKey(2, keyColors[1]),
              const SizedBox(height: 8),
              buildKey(3, keyColors[2]),
              const SizedBox(height: 8),
              buildKey(4, keyColors[3]),
              const SizedBox(height: 8),
              buildKey(5, keyColors[4]),
              const SizedBox(height: 8),
              buildKey(6, keyColors[5]),
              const SizedBox(height: 8),
              buildKey(7, keyColors[6]),
            ],
          ),
        ),
      ),
    );
  }
}
