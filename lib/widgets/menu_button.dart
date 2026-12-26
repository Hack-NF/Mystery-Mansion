import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../services/audio_service.dart';

class MenuButton extends StatelessWidget {
  const MenuButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.primary = false,
    this.enabled = true,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool primary;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final background =
        primary ? AppColors.gold : AppColors.cardNavy.withValues(alpha: 0.85);
    final foreground = primary ? AppColors.nightBlack : AppColors.parchment;
    final borderColor = primary ? AppColors.softGold : AppColors.mutedGold;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: enabled
            ? () {
                AudioService.instance.playUiClick();
                onPressed();
              }
            : null,
        icon: Icon(icon, size: 21),
        label: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              color: foreground,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
            ),
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: AppColors.cardNavy.withValues(alpha: 0.4),
          disabledForegroundColor: AppColors.lockedGrey,
          elevation: primary ? 5 : 0,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: borderColor, width: 1.2),
          ),
        ),
      ),
    );
  }
}
