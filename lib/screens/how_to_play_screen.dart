import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../widgets/mansion_background.dart';
import '../widgets/screen_header.dart';
import '../widgets/section_card.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({super.key});

  static const List<_Instruction> _instructions = [
    _Instruction(
      icon: Icons.explore_outlined,
      title: AppStrings.howToPlayStep1Title,
      body: AppStrings.howToPlayStep1Body,
    ),
    _Instruction(
      icon: Icons.touch_app_outlined,
      title: AppStrings.howToPlayStep2Title,
      body: AppStrings.howToPlayStep2Body,
    ),
    _Instruction(
      icon: Icons.search_outlined,
      title: AppStrings.howToPlayStep3Title,
      body: AppStrings.howToPlayStep3Body,
    ),
    _Instruction(
      icon: Icons.inventory_2_outlined,
      title: AppStrings.howToPlayStep4Title,
      body: AppStrings.howToPlayStep4Body,
    ),
    _Instruction(
      icon: Icons.extension_outlined,
      title: AppStrings.howToPlayStep5Title,
      body: AppStrings.howToPlayStep5Body,
    ),
    _Instruction(
      icon: Icons.lightbulb_outline,
      title: AppStrings.howToPlayStep6Title,
      body: AppStrings.howToPlayStep6Body,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MansionBackground(
        child: SafeArea(
          child: Column(
            children: [
              const ScreenHeader(title: AppStrings.howToPlayTitle),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: SectionCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              AppStrings.howToPlayIntro,
                              style: TextStyle(
                                color: AppColors.parchment,
                                fontSize: 16,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 24),
                            for (final instruction in _instructions) ...[
                              _InstructionRow(instruction: instruction),
                              const SizedBox(height: 14),
                            ],
                            const Divider(color: AppColors.mutedGold),
                            const SizedBox(height: 12),
                            const Text(
                              AppStrings.phaseNote,
                              style: TextStyle(
                                color: AppColors.mutedText,
                                fontSize: 13,
                                height: 1.5,
                              ),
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

class _Instruction {
  const _Instruction({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}

class _InstructionRow extends StatelessWidget {
  const _InstructionRow({required this.instruction});

  final _Instruction instruction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.darkBrown,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.mutedGold),
          ),
          child: Icon(instruction.icon, color: AppColors.softGold, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                instruction.title,
                style: const TextStyle(
                  color: AppColors.softGold,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                instruction.body,
                style: const TextStyle(
                  color: AppColors.parchment,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
