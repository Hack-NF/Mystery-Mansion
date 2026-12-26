import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mystery_mansion/constants/game_config.dart';
import 'package:mystery_mansion/game/state/entrance_hall_state.dart';
import 'package:mystery_mansion/screens/game_screen.dart';

import 'flame_image_helper.dart';

void main() {
  test('Entrance Hall puzzle chain can be solved', () async {
    var completed = false;
    final state = EntranceHallState(
      onCompleted: () async {
        completed = true;
      },
    );

    state.inspect('door');
    expect(state.levelCompleted, isFalse);
    expect(state.message, contains('padlock'));

    state.inspect('drawer');
    expect(state.drawerOpened, isFalse);

    state.inspect('bookshelf');
    expect(state.clues, contains('bookshelf_note'));

    state.inspect('painting');
    expect(state.hasItem('brass_key'), isTrue);

    state.inspect('drawer');
    expect(state.drawerOpened, isTrue);
    expect(state.hasItem('caretaker_letter'), isTrue);

    state.inspect('clock');
    expect(state.clues, contains('clock_time'));

    state.inspect('chest');
    expect(state.hasItem('magnifying_glass'), isTrue);

    state.inspect('lock');
    expect(state.showKeypad, isTrue);

    state.submitCode('111');
    expect(state.lockUnlocked, isFalse);
    expect(state.showKeypad, isFalse);

    state.inspect('lock');
    state.submitCode(EntranceHallState.lockCode);
    expect(state.lockUnlocked, isTrue);

    state.inspect('door');
    expect(state.levelCompleted, isTrue);
    expect(completed, isTrue);
  });

  test('Progressive hints are available', () {
    final state = EntranceHallState();
    expect(state.takeHint(), contains('bookshelf'));
    expect(state.takeHint(), contains('brass key'));
    expect(state.takeHint(), contains('clock'));
    expect(state.takeHint(), contains(EntranceHallState.lockCode));
    expect(state.takeHint(), contains('No more hints'));
  });

  testWidgets('Game screen shows HUD, dialogue and panel overlays',
      (WidgetTester tester) async {
    await tester.runAsync(primeFlameImages);
    await tester.pumpWidget(
      MaterialApp(home: GameScreen(level: GameConfig.levels.first)),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Entrance Hall'), findsWidgets);
    expect(find.textContaining('Tap or click an object'), findsOneWidget);
    expect(find.byTooltip('Inventory'), findsOneWidget);
    expect(find.byTooltip('Hint'), findsOneWidget);
    expect(find.byTooltip('Reveal hotspots'), findsOneWidget);
    await tester.tap(find.byTooltip('Reveal hotspots'));
    await tester.pump();

    await tester.tap(find.byTooltip('Inventory'));
    await tester.pump();
    expect(find.text("Alex's Inventory"), findsOneWidget);
    expect(find.textContaining('No items collected yet'), findsOneWidget);
    await tester.tap(find.byTooltip('Back').last);
    await tester.pump();

    await tester.tap(find.byTooltip('Hint'));
    await tester.pump();
    expect(find.text('Detective Hint'), findsOneWidget);
    expect(find.textContaining('bookshelf'), findsWidgets);
  });
}
