import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/asset_paths.dart';
import '../widgets/game_image.dart';
import '../widgets/mansion_background.dart';
import '../widgets/menu_button.dart';
import '../widgets/section_card.dart';
import 'how_to_play_screen.dart';
import 'level_selection_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _exitApp(BuildContext context) {
    if (kIsWeb) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.exitUnavailable)),
      );
      return;
    }
    SystemNavigator.pop();
  }

  void _navigate(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => screen,
        settings: screen is LevelSelectionScreen
            ? const RouteSettings(name: LevelSelectionScreen.routeName)
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.of(context).size.width < 820;

    return Scaffold(
      body: MansionBackground(
        assetPath: AssetPaths.mansionExterior,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: isCompact
                    ? _CompactLayout(
                        onPlay: () => _navigate(context, const LevelSelectionScreen()),
                        onHowToPlay: () => _navigate(context, const HowToPlayScreen()),
                        onSettings: () => _navigate(context, const SettingsScreen()),
                        onExit: () => _exitApp(context),
                      )
                    : _WideLayout(
                        onPlay: () => _navigate(context, const LevelSelectionScreen()),
                        onHowToPlay: () => _navigate(context, const HowToPlayScreen()),
                        onSettings: () => _navigate(context, const SettingsScreen()),
                        onExit: () => _exitApp(context),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock({required this.centered});

  final bool centered;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GameImage(
              assetPath: AssetPaths.crest,
              width: 84,
              height: 84,
              fit: BoxFit.contain,
              fallbackIcon: Icons.shield_outlined,
              fallbackSize: 64,
            ),
            if (!centered) ...[
              const SizedBox(width: 18),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.heroName.toUpperCase(),
                    style: TextStyle(
                      color: AppColors.softGold,
                      fontSize: 13,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    AppStrings.heroRole,
                    style: TextStyle(color: AppColors.mutedText, fontSize: 13),
                  ),
                ],
              ),
            ],
          ],
        ),
        const SizedBox(height: 24),
        Text(
          AppStrings.gameTitle.toUpperCase(),
          style: TextStyle(
            color: AppColors.softGold,
            fontSize: centered ? 42 : 56,
            fontWeight: FontWeight.bold,
            letterSpacing: 5,
            height: 1.08,
            shadows: const [
              Shadow(
                color: Color(0xCC000000),
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
            ],
          ),
          textAlign: centered ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 14),
        Container(width: centered ? 120 : 96, height: 2, color: AppColors.gold),
        const SizedBox(height: 16),
        Text(
          AppStrings.subtitle,
          style: const TextStyle(
            color: AppColors.parchment,
            fontSize: 18,
            letterSpacing: 2,
          ),
          textAlign: centered ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 10),
        Text(
          AppStrings.tagline,
          style: const TextStyle(
            color: AppColors.mutedText,
            fontSize: 14,
            fontStyle: FontStyle.italic,
            height: 1.5,
          ),
          textAlign: centered ? TextAlign.center : TextAlign.left,
        ),
      ],
    );
  }
}

class _MenuColumn extends StatelessWidget {
  const _MenuColumn({
    required this.onPlay,
    required this.onHowToPlay,
    required this.onSettings,
    required this.onExit,
  });

  final VoidCallback onPlay;
  final VoidCallback onHowToPlay;
  final VoidCallback onSettings;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MenuButton(
          label: AppStrings.play,
          icon: Icons.play_arrow,
          onPressed: onPlay,
          primary: true,
        ),
        const SizedBox(height: 12),
        MenuButton(
          label: AppStrings.howToPlay,
          icon: Icons.menu_book_outlined,
          onPressed: onHowToPlay,
        ),
        const SizedBox(height: 12),
        MenuButton(
          label: AppStrings.settings,
          icon: Icons.settings_outlined,
          onPressed: onSettings,
        ),
        const SizedBox(height: 12),
        MenuButton(
          label: AppStrings.exit,
          icon: Icons.exit_to_app,
          onPressed: onExit,
        ),
      ],
    );
  }
}

class _CompactLayout extends StatelessWidget {
  const _CompactLayout({
    required this.onPlay,
    required this.onHowToPlay,
    required this.onSettings,
    required this.onExit,
  });

  final VoidCallback onPlay;
  final VoidCallback onHowToPlay;
  final VoidCallback onSettings;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _TitleBlock(centered: true),
          const SizedBox(height: 28),
          _MenuColumn(
            onPlay: onPlay,
            onHowToPlay: onHowToPlay,
            onSettings: onSettings,
            onExit: onExit,
          ),
          const SizedBox(height: 20),
          const Text(
            AppStrings.phaseNote,
            style: TextStyle(color: AppColors.mutedText, fontSize: 12, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _WideLayout extends StatelessWidget {
  const _WideLayout({
    required this.onPlay,
    required this.onHowToPlay,
    required this.onSettings,
    required this.onExit,
  });

  final VoidCallback onPlay;
  final VoidCallback onHowToPlay;
  final VoidCallback onSettings;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Expanded(child: _TitleBlock(centered: false)),
        const SizedBox(width: 48),
        Expanded(
          child: SectionCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: GameImage(
                          assetPath: AssetPaths.alexPortrait,
                          height: 110,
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
                          height: 110,
                          fit: BoxFit.cover,
                          fallbackIcon: Icons.person_outline,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                const Divider(color: AppColors.mutedGold),
                const SizedBox(height: 22),
                _MenuColumn(
                  onPlay: onPlay,
                  onHowToPlay: onHowToPlay,
                  onSettings: onSettings,
                  onExit: onExit,
                ),
                const SizedBox(height: 20),
                const Text(
                  AppStrings.phaseNote,
                  style: TextStyle(color: AppColors.mutedText, fontSize: 12, height: 1.4),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
