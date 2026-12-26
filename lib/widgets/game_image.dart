import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

class GameImage extends StatelessWidget {
  const GameImage({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.fallbackIcon = Icons.image_outlined,
    this.fallbackSize = 40,
  });

  final String assetPath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final IconData fallbackIcon;
  final double fallbackSize;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      fit: fit,
      width: width,
      height: height,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: AppColors.deepNavy,
          alignment: Alignment.center,
          child: Icon(fallbackIcon, color: AppColors.mutedGold, size: fallbackSize),
        );
      },
    );
  }
}
