import 'package:flame/components.dart';

import '../constants/asset_paths.dart';
import '../game/components/hotspot.dart';
import '../game/components/room_background.dart';
import '../game/state/entrance_hall_state.dart';
import 'mystery_mansion_game.dart';

class EntranceHallGame extends MysteryMansionGame {
  EntranceHallGame({required this.state}) : super(levelId: 'entrance_hall');

  final EntranceHallState state;
  bool _showGuides = false;

  void setGuides(bool value) => _showGuides = value;

  @override
  Future<void> onLoad() async {
    await add(RoomBackground(assetPath: AssetPaths.entranceHall));
    await addAll(_createHotspots());
  }

  List<Hotspot> _createHotspots() {
    return [
      Hotspot(
        objectId: 'bookshelf',
        position: Vector2(175, 320),
        radius: 90,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('bookshelf'),
      ),
      Hotspot(
        objectId: 'painting',
        position: Vector2(420, 235),
        radius: 72,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('painting'),
      ),
      Hotspot(
        objectId: 'clock',
        position: Vector2(610, 220),
        radius: 55,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('clock'),
      ),
      Hotspot(
        objectId: 'drawer',
        position: Vector2(355, 480),
        radius: 85,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('drawer'),
      ),
      Hotspot(
        objectId: 'chest',
        position: Vector2(630, 490),
        radius: 78,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('chest'),
      ),
      Hotspot(
        objectId: 'door',
        position: Vector2(930, 315),
        radius: 105,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('door'),
      ),
      Hotspot(
        objectId: 'lock',
        position: Vector2(930, 455),
        radius: 42,
        showGuides: () => _showGuides,
        onInteract: () => state.inspect('lock'),
      ),
    ];
  }
}
