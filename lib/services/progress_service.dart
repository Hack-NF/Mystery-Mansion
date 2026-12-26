import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  ProgressService._();

  static final ProgressService instance = ProgressService._();

  static const String _unlockedCountKey = 'unlocked_level_count';
  static const int maxLevels = 4;

  final ValueNotifier<int> unlockedLevelCount = ValueNotifier<int>(1);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getInt(_unlockedCountKey) ?? 1;
    unlockedLevelCount.value = saved.clamp(1, maxLevels);
  }

  bool isUnlocked(int levelOrder) =>
      levelOrder <= unlockedLevelCount.value;

  Future<void> unlockLevel(int levelOrder) async {
    final target = levelOrder + 1;
    if (target <= unlockedLevelCount.value || target > maxLevels) return;
    unlockedLevelCount.value = target;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_unlockedCountKey, target);
  }

  Future<void> resetProgress() async {
    unlockedLevelCount.value = 1;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_unlockedCountKey, 1);
  }
}
