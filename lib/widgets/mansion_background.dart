import 'package:material_ui/material_ui.dart';

import '../constants/asset_paths.dart';
import 'game_image.dart';

class MansionBackground extends StatelessWidget {
  const MansionBackground({
    super.key,
    required this.child,
    this.assetPath = AssetPaths.homeBackground,
  });

  final Widget child;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GameImage(
          assetPath: assetPath,
          fit: BoxFit.cover,
          fallbackIcon: Icons.stairs_outlined,
          fallbackSize: 80,
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0x55080B14),
                Color(0xAA080B14),
                Color(0xE6080B14),
              ],
              stops: [0.0, 0.45, 1.0],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
