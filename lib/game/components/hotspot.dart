import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/app_colors.dart';

class Hotspot extends PositionComponent with TapCallbacks, HoverCallbacks {
  Hotspot({
    required this.objectId,
    required this.onInteract,
    required Vector2 position,
    required this.radius,
    required this.showGuides,
  }) : super(
          position: position,
          size: Vector2.all(radius * 2),
          anchor: Anchor.center,
        );

  final String objectId;
  final VoidCallback onInteract;
  final double radius;
  final bool Function() showGuides;

  bool _pressed = false;

  @override
  bool containsLocalPoint(Vector2 point) {
    return (point - Vector2.all(radius)).length <= radius;
  }

  @override
  void onTapDown(TapDownEvent event) {
    _pressed = true;
  }

  @override
  void onTapUp(TapUpEvent event) {
    _pressed = false;
    onInteract();
  }

  @override
  void onTapCancel(TapCancelEvent event) {
    _pressed = false;
  }

  @override
  void render(ui.Canvas canvas) {
    final reveal = showGuides();
    if (!isHovered && !_pressed && !reveal) {
      return;
    }

    final center = Offset(radius, radius);
    final active = isHovered || _pressed;
    final strength = _pressed ? 0.34 : (isHovered ? 0.22 : 0.12);

    canvas.drawCircle(
      center,
      radius,
      ui.Paint()
        ..shader = ui.Gradient.radial(
          center,
          radius,
          [
            AppColors.gold.withValues(alpha: strength),
            AppColors.gold.withValues(alpha: 0),
          ],
          const [0, 1],
        ),
    );

    canvas.drawCircle(
      center,
      radius * 0.88,
      ui.Paint()
        ..style = ui.PaintingStyle.stroke
        ..strokeWidth = active ? 2 : 1
        ..color = AppColors.softGold.withValues(alpha: active ? 0.7 : 0.32),
    );
  }
}
