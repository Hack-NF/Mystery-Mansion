import 'package:material_ui/material_ui.dart';

import 'constants/app_strings.dart';
import 'screens/home_screen.dart';
import 'services/audio_service.dart';
import 'services/progress_service.dart';
import 'services/settings_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.instance.load();
  await ProgressService.instance.load();
  await AudioService.instance.initialize();
  runApp(const MysteryMansionApp());
}

class MysteryMansionApp extends StatelessWidget {
  const MysteryMansionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.gameTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
