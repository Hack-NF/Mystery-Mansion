import 'package:audioplayers/audioplayers.dart';

import '../models/game_settings.dart';
import 'settings_service.dart';

class AudioService {
  AudioService._();

  static final AudioService instance = AudioService._();

  final AudioPlayer _musicPlayer = AudioPlayer();
  final AudioPlayer _sfxPlayer = AudioPlayer();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    await _musicPlayer.setReleaseMode(ReleaseMode.loop);
    SettingsService.instance.settings.addListener(_applySettings);
    _applySettings();
  }

  void _applySettings() {
    final settings = SettingsService.instance.settings.value;
    _applyMusic(settings).catchError((Object _) {});
    _sfxPlayer.setVolume(settings.soundEffectsVolume).catchError((Object _) {});
  }

  Future<void> _applyMusic(GameSettings settings) async {
    await _musicPlayer.setVolume(settings.musicVolume);
    if (!settings.musicEnabled || settings.musicVolume <= 0) {
      if (_musicPlayer.state == PlayerState.playing) {
        await _musicPlayer.pause();
      }
      return;
    }
    if (_musicPlayer.state != PlayerState.playing) {
      await _musicPlayer.play(AssetSource('audio/music/ambience.wav'));
    }
  }

  Future<void> playUiClick() async {
    final settings = SettingsService.instance.settings.value;
    if (!settings.soundEffectsEnabled || settings.soundEffectsVolume <= 0) {
      return;
    }
    try {
      await _sfxPlayer.play(
        AssetSource('audio/sfx/ui_click.wav'),
        volume: settings.soundEffectsVolume,
      );
    } catch (_) {
      // Audio playback is best-effort.
    }
  }
}
