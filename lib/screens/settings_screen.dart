import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../models/game_settings.dart';
import '../services/settings_service.dart';
import '../widgets/mansion_background.dart';
import '../widgets/screen_header.dart';
import '../widgets/section_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MansionBackground(
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(title: AppStrings.settingsTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: SectionCard(
                        child: ValueListenableBuilder<GameSettings>(
                          valueListenable: SettingsService.instance.settings,
                          builder: (context, settings, _) {
                            return Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _AudioSettingTile(
                                  icon: Icons.music_note_outlined,
                                  label: AppStrings.musicLabel,
                                  enabled: settings.musicEnabled,
                                  volume: settings.musicVolume,
                                  onEnabledChanged:
                                      SettingsService.instance.setMusicEnabled,
                                  onVolumeChanged:
                                      SettingsService.instance.setMusicVolume,
                                ),
                                const Divider(color: AppColors.mutedGold),
                                _AudioSettingTile(
                                  icon: Icons.volume_up_outlined,
                                  label: AppStrings.sfxLabel,
                                  enabled: settings.soundEffectsEnabled,
                                  volume: settings.soundEffectsVolume,
                                  onEnabledChanged: SettingsService
                                      .instance.setSoundEffectsEnabled,
                                  onVolumeChanged: SettingsService
                                      .instance.setSoundEffectsVolume,
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  AppStrings.phaseNote,
                                  style: TextStyle(
                                    color: AppColors.mutedText,
                                    fontSize: 12,
                                    height: 1.5,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AudioSettingTile extends StatelessWidget {
  const _AudioSettingTile({
    required this.icon,
    required this.label,
    required this.enabled,
    required this.volume,
    required this.onEnabledChanged,
    required this.onVolumeChanged,
  });

  final IconData icon;
  final String label;
  final bool enabled;
  final double volume;
  final ValueChanged<bool> onEnabledChanged;
  final ValueChanged<double> onVolumeChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          activeThumbColor: AppColors.gold,
          secondary: Icon(icon, color: AppColors.softGold),
          title: Text(
            label,
            style: const TextStyle(color: AppColors.parchment, fontSize: 16),
          ),
          value: enabled,
          onChanged: onEnabledChanged,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 8, 12),
          child: Row(
            children: [
              const Text(
                AppStrings.volumeLabel,
                style: TextStyle(color: AppColors.mutedText, fontSize: 13),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Slider(
                  activeColor: AppColors.gold,
                  inactiveColor: AppColors.lockedGrey,
                  value: volume,
                  onChanged: enabled ? onVolumeChanged : null,
                ),
              ),
              SizedBox(
                width: 42,
                child: Text(
                  '${(volume * 100).round()}%',
                  style: const TextStyle(
                    color: AppColors.softGold,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
