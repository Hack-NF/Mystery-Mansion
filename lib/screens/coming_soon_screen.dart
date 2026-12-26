import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/asset_paths.dart';
import '../models/level_model.dart';
import '../widgets/game_image.dart';
import '../widgets/mansion_background.dart';
import '../widgets/screen_header.dart';
import '../widgets/section_card.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.level});

  final LevelModel level;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MansionBackground(
        assetPath: level.backgroundAsset,
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(title: AppStrings.comingSoonTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: SectionCard(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: GameImage(
                                assetPath: AssetPaths.objLock,
                                height: 150,
                                width: 150,
                                fit: BoxFit.cover,
                                fallbackIcon: Icons.lock_outline,
                                fallbackSize: 48,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              level.title,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontSize: 26,
                                    color: AppColors.softGold,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              AppStrings.comingSoonBody,
                              style: TextStyle(
                                color: AppColors.parchment,
                                fontSize: 15,
                                height: 1.6,
                              ),
                              textAlign: TextAlign.center,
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
