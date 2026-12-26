import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/game_config.dart';

class MysteryMansionGame extends FlameGame {
  MysteryMansionGame({required this.levelId})
      : super(
          camera: CameraComponent.withFixedResolution(
            width: GameConfig.logicalResolution.width,
            height: GameConfig.logicalResolution.height,
          ),
        ) {
    images.prefix = '';
  }

  final String levelId;

  @override
  Color backgroundColor() => AppColors.nightBlack;
}
