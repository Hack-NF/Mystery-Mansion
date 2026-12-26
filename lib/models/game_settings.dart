class GameSettings {
  const GameSettings({
    this.musicEnabled = true,
    this.soundEffectsEnabled = true,
    this.musicVolume = 0.5,
    this.soundEffectsVolume = 0.7,
  });

  final bool musicEnabled;
  final bool soundEffectsEnabled;
  final double musicVolume;
  final double soundEffectsVolume;

  GameSettings copyWith({
    bool? musicEnabled,
    bool? soundEffectsEnabled,
    double? musicVolume,
    double? soundEffectsVolume,
  }) {
    return GameSettings(
      musicEnabled: musicEnabled ?? this.musicEnabled,
      soundEffectsEnabled: soundEffectsEnabled ?? this.soundEffectsEnabled,
      musicVolume: musicVolume ?? this.musicVolume,
      soundEffectsVolume: soundEffectsVolume ?? this.soundEffectsVolume,
    );
  }
}
