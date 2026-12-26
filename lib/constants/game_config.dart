import '../models/level_model.dart';

import 'package:flutter/widgets.dart';

abstract final class GameConfig {
  static const Size logicalResolution = Size(1280, 720);
  static const double menuMaxWidth = 560;
  static const int totalLevels = 4;

  static const List<LevelModel> levels = [
    LevelModel(
      id: 'entrance_hall',
      order: 1,
      title: 'Entrance Hall',
      description: 'The front doors have sealed behind Alex.',
      backgroundAsset: 'assets/images/rooms/bg_entrance_hall.jpg',
      unlocked: true,
    ),
    LevelModel(
      id: 'study_room',
      order: 2,
      title: 'Study Room',
      description: 'A desk holds secrets yet to be uncovered.',
      backgroundAsset: 'assets/images/rooms/bg_study_room.jfif',
      unlocked: false,
    ),
    LevelModel(
      id: 'secret_library',
      order: 3,
      title: 'Secret Library',
      description: 'Hidden shelves guard a forgotten story.',
      backgroundAsset: 'assets/images/rooms/bg_secret_library.webp',
      unlocked: false,
    ),
    LevelModel(
      id: 'final_secret_room',
      order: 4,
      title: 'Final Secret Room',
      description: 'The last door conceals the mansion\'s truth.',
      backgroundAsset: 'assets/images/rooms/bg_final_room.jfif',
      unlocked: false,
    ),
  ];
}
