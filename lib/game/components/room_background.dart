import 'dart:math';
import 'dart:ui' as ui;

import 'package:flame/components.dart';

import '../../constants/game_config.dart';

class RoomBackground extends SpriteComponent {
  RoomBackground({required this.assetPath})
      : super(
          anchor: Anchor.topLeft,
          paint: ui.Paint()..filterQuality = ui.FilterQuality.high,
        );

  final String assetPath;

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load(assetPath);
    final src = sprite!.srcSize;
    final target = Vector2(
      GameConfig.logicalResolution.width,
      GameConfig.logicalResolution.height,
    );
    final scale = max(target.x / src.x, target.y / src.y);
    size = src * scale;
    position = Vector2(
      (target.x - size.x) / 2,
      (target.y - size.y) / 2,
    );
  }
}

