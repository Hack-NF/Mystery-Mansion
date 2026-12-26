class LevelModel {
  const LevelModel({
    required this.id,
    required this.order,
    required this.title,
    required this.description,
    required this.backgroundAsset,
    required this.unlocked,
  });

  final String id;
  final int order;
  final String title;
  final String description;
  final String backgroundAsset;
  final bool unlocked;

  bool get isLocked => !unlocked;
}
