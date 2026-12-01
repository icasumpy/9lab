import 'package:material_ui/material_ui.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF1F4F8),
      body: Center(
        child: SpinKitFadingCircle(color: Color(0xFF55A8F7), size: 54),
      ),
    );
  }
}
