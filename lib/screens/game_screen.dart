import 'package:flame/game.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../game/entrance_hall_game.dart';
import '../game/state/entrance_hall_state.dart';
import '../models/level_model.dart';
import '../services/audio_service.dart';
import '../services/progress_service.dart';
import '../widgets/app_back_button.dart';
import '../widgets/game_image.dart';
import '../widgets/menu_button.dart';
import '../widgets/section_card.dart';
import 'level_selection_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.level});

  final LevelModel level;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final EntranceHallState _state = EntranceHallState(
    onCompleted: () => ProgressService.instance.unlockLevel(1),
  );
  late final EntranceHallGame _game = EntranceHallGame(state: _state);
  bool _guidesOn = false;

  @override
  void initState() {
    super.initState();
    _state.addListener(_syncOverlays);
  }

  @override
  void dispose() {
    _state.removeListener(_syncOverlays);
    super.dispose();
  }

  void _syncOverlays() {
    if (_state.showKeypad) {
      _game.overlays.add('keypad');
    } else {
      _game.overlays.remove('keypad');
    }
    if (_state.levelCompleted) {
      _game.overlays.add('victory');
    }
  }

  void _toggleOverlay(String name) {
    AudioService.instance.playUiClick();
    if (!_game.overlays.isActive(name) && name == 'hint') {
      _state.takeHint();
    }
    _game.overlays.toggle(name);
  }

  void _toggleGuides() {
    AudioService.instance.playUiClick();
    _guidesOn = !_guidesOn;
    _game.setGuides(_guidesOn);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget<EntranceHallGame>(
        game: _game,
        initialActiveOverlays: const ['hud', 'dialogue'],
        overlayBuilderMap: {
          'hud': (context, game) => _HudOverlay(
                state: _state,
                title: widget.level.title,
                guidesOn: _guidesOn,
                onInventory: () => _toggleOverlay('inventory'),
                onHint: () => _toggleOverlay('hint'),
                onGuides: _toggleGuides,
              ),
          'dialogue': (context, game) => _DialogueOverlay(state: _state),
          'inventory': (context, game) => _InventoryOverlay(
                state: _state,
                onClose: () => _game.overlays.remove('inventory'),
              ),
          'hint': (context, game) => _HintOverlay(
                state: _state,
                onClose: () => _game.overlays.remove('hint'),
              ),
          'keypad': (context, game) => _KeypadOverlay(state: _state),
          'victory': (context, game) => _VictoryOverlay(
                onBackToRooms: () => Navigator.of(context).popUntil(
                  (route) => route.settings.name == LevelSelectionScreen.routeName,
                ),
                onReplay: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => GameScreen(level: widget.level),
                  ),
                ),
              ),
        },
      ),
    );
  }
}

class _HudOverlay extends StatelessWidget {
  const _HudOverlay({
    required this.state,
    required this.title,
    required this.guidesOn,
    required this.onInventory,
    required this.onHint,
    required this.onGuides,
  });

  final EntranceHallState state;
  final String title;
  final bool guidesOn;
  final VoidCallback onInventory;
  final VoidCallback onHint;
  final VoidCallback onGuides;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: SectionCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                const AppBackButton(),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
                  ),
                ),
                AnimatedBuilder(
                  animation: state,
                  builder: (context, _) => Stack(
                    alignment: Alignment.center,
                    children: [
                      IconButton(
                        onPressed: onInventory,
                        icon: const Icon(Icons.inventory_2_outlined,
                            color: AppColors.softGold),
                        tooltip: 'Inventory',
                      ),
                      if (state.inventory.isNotEmpty)
                        Positioned(
                          right: 4,
                          top: 4,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            decoration: const BoxDecoration(
                              color: AppColors.gold,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${state.inventory.length}',
                              style: const TextStyle(
                                color: AppColors.nightBlack,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onGuides,
                  icon: Icon(
                    guidesOn
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: guidesOn ? AppColors.gold : AppColors.softGold,
                  ),
                  tooltip: 'Reveal hotspots',
                ),
                IconButton(
                  onPressed: onHint,
                  icon: const Icon(Icons.lightbulb_outline,
                      color: AppColors.softGold),
                  tooltip: 'Hint',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DialogueOverlay extends StatelessWidget {
  const _DialogueOverlay({required this.state});

  final EntranceHallState state;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: AnimatedBuilder(
            animation: state,
            builder: (context, _) => SectionCard(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (state.messageAsset != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: GameImage(
                        assetPath: state.messageAsset!,
                        width: 54,
                        height: 54,
                        fit: BoxFit.cover,
                        fallbackIcon: Icons.search_outlined,
                        fallbackSize: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.message,
                          style: const TextStyle(
                            color: AppColors.parchment,
                            fontSize: 15,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Tap or click objects in the room to investigate.',
                          style: TextStyle(
                            color: AppColors.mutedText,
                            fontSize: 11,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InventoryOverlay extends StatelessWidget {
  const _InventoryOverlay({
    required this.state,
    required this.onClose,
  });

  final EntranceHallState state;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return _FullScreenPanel(
      title: 'Alex\'s Inventory',
      onClose: onClose,
      child: AnimatedBuilder(
        animation: state,
        builder: (context, _) {
          if (state.inventory.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No items collected yet. Investigate the room!',
                style: TextStyle(color: AppColors.mutedText, fontSize: 15),
                textAlign: TextAlign.center,
              ),
            );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final item in state.inventory) ...[
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: GameImage(
                        assetPath: item.imageAsset,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        fallbackIcon: Icons.inventory_2_outlined,
                        fallbackSize: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              color: AppColors.softGold,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.description,
                            style: const TextStyle(
                              color: AppColors.parchment,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(color: AppColors.mutedGold),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _HintOverlay extends StatelessWidget {
  const _HintOverlay({required this.state, required this.onClose});

  final EntranceHallState state;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return _FullScreenPanel(
      title: 'Detective Hint',
      onClose: onClose,
      child: Text(
        state.currentHint ?? '',
        style: const TextStyle(
          color: AppColors.parchment,
          fontSize: 16,
          height: 1.6,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _KeypadOverlay extends StatefulWidget {
  const _KeypadOverlay({required this.state});

  final EntranceHallState state;

  @override
  State<_KeypadOverlay> createState() => _KeypadOverlayState();
}

class _KeypadOverlayState extends State<_KeypadOverlay> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _FullScreenPanel(
      title: 'Padlock Code',
      onClose: widget.state.closeKeypad,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Enter the three-digit code from the clock.',
            style: TextStyle(color: AppColors.mutedText, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: 160,
            child: TextField(
              controller: _controller,
              autofocus: true,
              maxLength: 3,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              style: const TextStyle(
                color: AppColors.softGold,
                fontSize: 28,
                letterSpacing: 10,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: AppColors.nightBlack,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: AppColors.mutedGold),
                ),
              ),
              onSubmitted: (_) => _submit(),
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _submit,
            icon: const Icon(Icons.lock_open_outlined),
            label: const Text('UNLOCK'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.nightBlack,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }

  void _submit() {
    AudioService.instance.playUiClick();
    widget.state.submitCode(_controller.text);
  }
}

class _VictoryOverlay extends StatelessWidget {
  const _VictoryOverlay({
    required this.onBackToRooms,
    required this.onReplay,
  });

  final VoidCallback onBackToRooms;
  final VoidCallback onReplay;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xD9080B14),
      alignment: Alignment.center,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SectionCard(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.key_outlined,
                    color: AppColors.softGold, size: 64),
                const SizedBox(height: 16),
                Text(
                  'Entrance Hall Cleared!',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 28,
                        color: AppColors.softGold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Alex opens the door and escapes the Entrance Hall. '
                  'The Study Room is now unlocked.',
                  style: TextStyle(
                    color: AppColors.parchment,
                    fontSize: 15,
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                MenuButton(
                  label: '${AppStrings.back} to Rooms',
                  icon: Icons.door_front_door_outlined,
                  onPressed: onBackToRooms,
                  primary: true,
                ),
                const SizedBox(height: 12),
                MenuButton(
                  label: 'Replay Room',
                  icon: Icons.replay_outlined,
                  onPressed: onReplay,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FullScreenPanel extends StatelessWidget {
  const _FullScreenPanel({
    required this.title,
    required this.child,
    required this.onClose,
  });

  final String title;
  final Widget child;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xCC080B14),
      alignment: Alignment.center,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: SectionCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontSize: 24),
                          ),
                        ),
                        AppBackButton(onPressed: onClose),
                      ],
                    ),
                    const Divider(color: AppColors.mutedGold),
                    const SizedBox(height: 16),
                    child,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
