import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/asset_paths.dart';
import '../models/level_model.dart';
import '../services/audio_service.dart';

import '../widgets/game_image.dart';
import '../widgets/mansion_background.dart';
import '../widgets/menu_button.dart';
import '../widgets/screen_header.dart';
import '../widgets/section_card.dart';
import 'game_screen.dart';

class LevelIntroductionScreen extends StatelessWidget {
  const LevelIntroductionScreen({super.key, required this.level});

  final LevelModel level;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.of(context).size.width < 760;

    return Scaffold(
      body: MansionBackground(
        assetPath: level.backgroundAsset,
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: level.title,
                subtitle: AppStrings.introductionSubtitle,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 900),
                      child: SectionCard(
                        padding: const EdgeInsets.all(24),
                        child: isCompact
                            ? _IntroductionContent(
                                compact: true,
                                level: level,
                                onContinue: () => _continue(context),
                              )
                            : _IntroductionContent(
                                compact: false,
                                level: level,
                                onContinue: () => _continue(context),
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

  void _continue(BuildContext context) {
    AudioService.instance.playUiClick();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => GameScreen(level: level),
      ),
    );
  }
}

class _IntroductionContent extends StatelessWidget {
  const _IntroductionContent({
    required this.compact,
    required this.level,
    required this.onContinue,
  });

  final bool compact;
  final LevelModel level;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final dialogue = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.format_quote, color: AppColors.gold, size: 26),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                AppStrings.introductionSpeaker.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.gold,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          AppStrings.introductionNarrative,
          style: TextStyle(
            color: AppColors.parchment,
            fontSize: 16,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 24),
        const Divider(color: AppColors.mutedGold),
        const SizedBox(height: 20),
        MenuButton(
          label: AppStrings.continueButton,
          icon: Icons.arrow_forward,
          onPressed: onContinue,
          primary: true,
        ),
      ],
    );

    if (compact) {
      return Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: GameImage(
              assetPath: level.backgroundAsset,
              height: 150,
              fit: BoxFit.cover,
              fallbackIcon: Icons.door_front_door_outlined,
            ),
          ),
          const SizedBox(height: 20),
          dialogue,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: GameImage(
                  assetPath: level.backgroundAsset,
                  height: 195,
                  fit: BoxFit.cover,
                  fallbackIcon: Icons.door_front_door_outlined,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: GameImage(
                        assetPath: AssetPaths.alexPortrait,
                        height: 130,
                        fit: BoxFit.cover,
                        fallbackIcon: Icons.person_outline,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: GameImage(
                        assetPath: AssetPaths.caretakerPortrait,
                        height: 130,
                        fit: BoxFit.cover,
                        fallbackIcon: Icons.person_outline,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                '${AppStrings.heroName}  /  ${AppStrings.introductionSpeaker}',
                style: TextStyle(
                  color: AppColors.mutedText,
                  fontSize: 12,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 28),
        Expanded(flex: 5, child: dialogue),
      ],
    );
  }
}
