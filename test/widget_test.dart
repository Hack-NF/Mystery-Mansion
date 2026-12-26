import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mystery_mansion/constants/app_strings.dart';
import 'package:mystery_mansion/constants/asset_paths.dart';
import 'package:mystery_mansion/constants/game_config.dart';
import 'package:mystery_mansion/main.dart';

import 'flame_image_helper.dart';

void main() {
  test('All referenced asset paths exist and are registered', () async {
    final paths = <String>[
      AssetPaths.homeBackground,
      AssetPaths.mansionExterior,
      AssetPaths.crest,
      AssetPaths.alexPortrait,
      AssetPaths.caretakerPortrait,
      AssetPaths.ambience,
      AssetPaths.uiClick,
      ...AssetPaths.interactiveObjects,
      ...AssetPaths.inventoryObjects,
      ...GameConfig.levels.map((level) => level.backgroundAsset),
    ];

    for (final path in paths) {
      expect(File(path).existsSync(), isTrue, reason: 'Missing file: $path');
      final data = await rootBundle.load(path);
      expect(data.lengthInBytes, greaterThan(0), reason: 'Empty asset: $path');
    }
  });

  testWidgets('Home screen shows title and menus', (WidgetTester tester) async {
    await tester.pumpWidget(const MysteryMansionApp());
    await tester.pumpAndSettle();

    expect(find.text('MYSTERY MANSION'), findsOneWidget);
    expect(find.text('PLAY'), findsOneWidget);
    expect(find.text('HOW TO PLAY'), findsOneWidget);
    expect(find.text('SETTINGS'), findsOneWidget);
    expect(find.text('EXIT'), findsOneWidget);
  });

  testWidgets('Navigation works for all menu screens', (WidgetTester tester) async {
    await tester.pumpWidget(const MysteryMansionApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('HOW TO PLAY'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.howToPlayStep1Title), findsOneWidget);
    expect(find.text(AppStrings.howToPlayStep6Title), findsOneWidget);
    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();

    await tester.tap(find.text('SETTINGS'));
    await tester.pumpAndSettle();
    expect(find.byType(Switch), findsNWidgets(2));
    expect(find.byType(Slider), findsNWidgets(2));
    await tester.tap(find.byTooltip(AppStrings.back));
    await tester.pumpAndSettle();

    await tester.tap(find.text('PLAY'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.levelSelectionTitle), findsOneWidget);
    expect(find.text('Entrance Hall'), findsOneWidget);
    expect(find.text(AppStrings.availableLabel.toUpperCase()), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Final Secret Room'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Study Room'), findsOneWidget);
    expect(find.text('Secret Library'), findsOneWidget);
    expect(find.text('Final Secret Room'), findsOneWidget);
    expect(find.text(AppStrings.lockedLabel.toUpperCase()), findsNWidgets(3));
  });

  testWidgets('Locked level warns and Entrance Hall opens introduction',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MysteryMansionApp());
    await tester.pumpAndSettle();
    await tester.tap(find.text('PLAY'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Study Room'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Study Room:'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Entrance Hall'));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.introductionNarrative), findsOneWidget);
    expect(find.text(AppStrings.continueButton.toUpperCase()), findsOneWidget);

    await tester.ensureVisible(find.text(AppStrings.continueButton.toUpperCase()));
    await tester.pumpAndSettle();
    await tester.runAsync(primeFlameImages);
    await tester.tap(find.text(AppStrings.continueButton.toUpperCase()));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Tap or click an object'), findsOneWidget);
    expect(find.byTooltip('Inventory'), findsOneWidget);
  });
}
