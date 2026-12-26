import 'package:flutter/foundation.dart';

import '../../constants/asset_paths.dart';
import '../../models/inventory_item.dart';

class EntranceHallState extends ChangeNotifier {
  EntranceHallState({this.onCompleted});

  static const String lockCode = '315';

  static const InventoryItem brassKey = InventoryItem(
    id: 'brass_key',
    name: 'Brass Key',
    description: 'A small, ornate key hidden behind the portrait.',
    imageAsset: AssetPaths.objKey,
  );

  static const InventoryItem caretakerLetter = InventoryItem(
    id: 'caretaker_letter',
    name: "Caretaker's Letter",
    description: 'A note referring to the hands of the clock.',
    imageAsset: AssetPaths.objLetter,
  );

  static const InventoryItem magnifyingGlass = InventoryItem(
    id: 'magnifying_glass',
    name: 'Magnifying Glass',
    description: 'Alex uses it to read faded inscriptions.',
    imageAsset: AssetPaths.objMagnifier,
  );

  static const List<String> hints = [
    'Begin with the bookshelf and the portrait on the wall.',
    'The portrait hides a brass key. Try it on the drawer.',
    "The caretaker's letter mentions the clock. Read the clock's hands.",
    'Enter 315 on the padlock, then tap the entrance door.',
  ];

  final Future<void> Function()? onCompleted;

  final List<InventoryItem> inventory = [];
  final List<String> clues = [];

  String message = 'Tap or click an object to investigate the Entrance Hall.';
  String? messageAsset;
  bool drawerOpened = false;
  bool lockUnlocked = false;
  bool levelCompleted = false;
  bool showKeypad = false;
  int hintIndex = 0;
  String? currentHint;

  bool hasItem(String id) => inventory.any((item) => item.id == id);
  bool hasClue(String id) => clues.contains(id);

  void _say(String text, {String? asset}) {
    message = text;
    messageAsset = asset;
    notifyListeners();
  }

  void _addItem(InventoryItem item) {
    if (!hasItem(item.id)) {
      inventory.add(item);
    }
  }

  void _addClue(String id) {
    if (!hasClue(id)) {
      clues.add(id);
    }
  }

  void inspect(String objectId) {
    if (levelCompleted) return;
    switch (objectId) {
      case 'bookshelf':
        _addClue('bookshelf_note');
        _say(
          "A torn note reads: 'The caretaker hides the key behind the portrait.'",
          asset: AssetPaths.objBook,
        );
      case 'painting':
        if (!hasItem(brassKey.id)) {
          _addItem(brassKey);
          _addClue('portrait_key');
          _say(
            'Behind the portrait, Alex finds a small brass key.',
            asset: brassKey.imageAsset,
          );
        } else {
          _say(
            'The empty frame conceals nothing else.',
            asset: AssetPaths.objPainting,
          );
        }
      case 'drawer':
        if (!drawerOpened && !hasItem(brassKey.id)) {
          _say(
            'The drawer is locked. A small brass key might fit.',
            asset: AssetPaths.objDrawer,
          );
          return;
        }
        if (!drawerOpened) {
          drawerOpened = true;
          _addItem(caretakerLetter);
          _addClue('clock_reference');
          _say(
            "The drawer opens. A letter says: 'The padlock remembers the hands of the clock.'",
            asset: caretakerLetter.imageAsset,
          );
        } else {
          _say(
            'The drawer is empty now.',
            asset: AssetPaths.objDrawer,
          );
        }
      case 'clock':
        _addClue('clock_time');
        _say(
          'The clock is frozen at 3:15. Its hands read three, one and five.',
          asset: AssetPaths.objClock,
        );
      case 'chest':
        if (!hasItem(magnifyingGlass.id)) {
          _addItem(magnifyingGlass);
          _say(
            'Inside the old chest rests a magnifying glass.',
            asset: magnifyingGlass.imageAsset,
          );
        } else {
          _say(
            'The chest holds nothing else of use.',
            asset: AssetPaths.objChest,
          );
        }
      case 'lock':
        if (lockUnlocked) {
          _say('The padlock is already open.', asset: AssetPaths.objLock);
          return;
        }
        if (!hasClue('clock_reference') && !hasClue('clock_time')) {
          _say(
            'A three-digit padlock. A clue about the code must be nearby.',
            asset: AssetPaths.objLock,
          );
          return;
        }
        showKeypad = true;
        _say(
          'Enter the three digits from the clock.',
          asset: AssetPaths.objLock,
        );
      case 'door':
        if (lockUnlocked) {
          levelCompleted = true;
          _say(
            'The heavy door swings open. Alex escapes the Entrance Hall!',
            asset: AssetPaths.objDoor,
          );
          onCompleted?.call();
        } else {
          _say(
            'The massive door will not budge. A padlock holds it shut.',
            asset: AssetPaths.objLock,
          );
        }
    }
  }

  void submitCode(String code) {
    showKeypad = false;
    if (code.trim() == lockCode) {
      lockUnlocked = true;
      _addClue('lock_opened');
      _say(
        'The padlock clicks open. Now tap the entrance door to escape!',
        asset: AssetPaths.objDoor,
      );
    } else {
      _say(
        'The code is wrong. Check the caretaker\'s letter and the clock.',
        asset: AssetPaths.objLock,
      );
    }
  }

  void closeKeypad() {
    showKeypad = false;
    notifyListeners();
  }

  String takeHint() {
    if (hintIndex >= hints.length) {
      currentHint = 'No more hints. Look carefully at every object!';
    } else {
      currentHint = hints[hintIndex];
      hintIndex++;
    }
    _say('Hint: $currentHint');
    return currentHint!;
  }
}

