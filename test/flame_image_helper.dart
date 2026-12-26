import 'package:flame/flame.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mystery_mansion/constants/asset_paths.dart';

Future<void> primeFlameImages() async {
  Flame.images.prefix = '';
  Flame.images.add(AssetPaths.entranceHall, await createTestImage(cache: false));
}
