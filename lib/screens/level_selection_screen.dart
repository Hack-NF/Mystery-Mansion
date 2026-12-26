import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/asset_paths.dart';
import '../constants/game_config.dart';
import '../models/level_model.dart';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../widgets/game_image.dart';
import '../widgets/mansion_background.dart';
import '../widgets/screen_header.dart';
import '../widgets/section_card.dart';
import 'coming_soon_screen.dart';
import 'level_introduction_screen.dart';

class LevelSelectionScreen extends StatelessWidget {
  const LevelSelectionScreen({super.key});

  static const String routeName = '/levels';

  void _openLevel(BuildContext context, LevelModel level) {
    AudioService.instance.playUiClick();
    if (!ProgressService.instance.isUnlocked(level.order)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${level.title}: ${AppStrings.lockedMessage}'),
          backgroundColor: AppColors.darkBrown,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final Widget destination = level.order == 1
        ? LevelIntroductionScreen(level: level)
        : ComingSoonScreen(level: level);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MansionBackground(
        assetPath: AssetPaths.homeBackground,
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(
                title: AppStrings.levelSelectionTitle,
                subtitle: AppStrings.levelSelectionSubtitle,
              ),
              Expanded(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Center(
                    child: ValueListenableBuilder<int>(
                      valueListenable: ProgressService.instance.unlockedLevelCount,
                      builder: (context, unlockedCount, _) {
                        return ListView(
                          padding: const EdgeInsets.all(24),
                          children: [
                            for (final level in GameConfig.levels) ...[
                              _LevelCard(
                                level: level,
                                locked: level.order > unlockedCount,
                                onTap: () => _openLevel(context, level),
                              ),
                              const SizedBox(height: 16),
                            ],
                            const SizedBox(height: 6),
                            const _ObjectShowcase(),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 24, 18),
                child: Text(
                  AppStrings.phaseNote,
                  style: TextStyle(color: AppColors.mutedText, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({
    required this.level,
    required this.locked,
    required this.onTap,
  });

  final LevelModel level;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: locked ? 0.78 : 1,
      child: SectionCard(
        padding: const EdgeInsets.all(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 168,
                  height: 112,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      GameImage(
                        assetPath: level.backgroundAsset,
                        fit: BoxFit.cover,
                        fallbackIcon: Icons.door_front_door_outlined,
                        fallbackSize: 36,
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0x11000000), Color(0x88000000)],
                          ),
                        ),
                      ),
                      if (locked)
                        Container(
                          color: const Color(0x66080B14),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.lock,
                            color: AppColors.softGold,
                            size: 34,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ROOM ${level.order}',
                      style: const TextStyle(
                        color: AppColors.gold,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      level.title,
                      style: const TextStyle(
                        color: AppColors.parchment,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      level.description,
                      style: const TextStyle(
                        color: AppColors.mutedText,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _StatusChip(locked: locked),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                locked ? Icons.lock_outline : Icons.arrow_forward_ios,
                color: locked ? AppColors.lockedGrey : AppColors.softGold,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.locked});

  final bool locked;

  @override
  Widget build(BuildContext context) {
    final label = locked ? AppStrings.lockedLabel : AppStrings.availableLabel;
    final color = locked ? AppColors.lockedGrey : AppColors.gold;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.8)),
        color: color.withValues(alpha: 0.12),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class _ObjectShowcase extends StatelessWidget {
  const _ObjectShowcase();

  static const List<String> _objects = [
    AssetPaths.objLock,
    AssetPaths.objKey,
    AssetPaths.objMagnifier,
    AssetPaths.objLetter,
    AssetPaths.objClock,
  ];

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'OBJECTS AWAITING INVESTIGATION',
            style: TextStyle(
              color: AppColors.gold,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.8,
            ),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = (constraints.maxWidth - 48) / 5;
              return Row(
                children: [
                  for (final path in _objects) ...[
                    Expanded(
                      child: SizedBox(
                        width: itemWidth,
                        height: 72,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: GameImage(
                            assetPath: path,
                            fit: BoxFit.cover,
                            fallbackIcon: Icons.search_outlined,
                            fallbackSize: 24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
