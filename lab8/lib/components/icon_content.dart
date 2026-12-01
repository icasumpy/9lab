import 'package:material_ui/material_ui.dart';

import '../constants/constants.dart';

class IconContent extends StatelessWidget {
  const IconContent({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 72, color: Colors.white),
        const SizedBox(height: 12),
        Text(label, style: kLabelTextStyle),
      ],
    );
  }
}
