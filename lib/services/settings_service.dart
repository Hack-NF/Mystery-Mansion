import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/game_settings.dart';

class SettingsService {
  SettingsService._();

  static final SettingsService instance = SettingsService._();

  static const String _musicKey = 'music_enabled';
  static const String _sfxKey = 'sfx_enabled';
  static const String _musicVolumeKey = 'music_volume';
  static const String _sfxVolumeKey = 'sfx_volume';

  final ValueNotifier<GameSettings> settings =
      ValueNotifier<GameSettings>(const GameSettings());

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    settings.value = GameSettings(
      musicEnabled: prefs.getBool(_musicKey) ?? true,
      soundEffectsEnabled: prefs.getBool(_sfxKey) ?? true,
      musicVolume: (prefs.getDouble(_musicVolumeKey) ?? 0.5).clamp(0.0, 1.0),
      soundEffectsVolume: (prefs.getDouble(_sfxVolumeKey) ?? 0.7).clamp(0.0, 1.0),
    );
  }

  Future<void> setMusicEnabled(bool value) async {
    _update(settings.value.copyWith(musicEnabled: value));
    await _save(_musicKey, value);
  }

  Future<void> setSoundEffectsEnabled(bool value) async {
    _update(settings.value.copyWith(soundEffectsEnabled: value));
    await _save(_sfxKey, value);
  }

  Future<void> setMusicVolume(double value) async {
    _update(settings.value.copyWith(musicVolume: value.clamp(0.0, 1.0)));
    await _save(_musicVolumeKey, settings.value.musicVolume);
  }

  Future<void> setSoundEffectsVolume(double value) async {
    _update(
      settings.value.copyWith(soundEffectsVolume: value.clamp(0.0, 1.0)),
    );
    await _save(_sfxVolumeKey, settings.value.soundEffectsVolume);
  }

  void _update(GameSettings value) {
    settings.value = value;
  }

  Future<void> _save(String key, Object value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    }
  }
}
