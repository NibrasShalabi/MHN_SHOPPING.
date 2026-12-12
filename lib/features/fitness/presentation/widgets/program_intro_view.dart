import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom/custom_button.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../domain/entities/health_program.dart';

/// What the customer reads before any question: who, how, the terms,
/// price and hours. The form opens only once the notes are agreed to.
class ProgramIntroView extends StatefulWidget {
  final HealthProgram program;
  final VoidCallback onContinue;

  const ProgramIntroView({super.key, required this.program, required this.onContinue});

  @override
  State<ProgramIntroView> createState() => _ProgramIntroViewState();
}

class _ProgramIntroViewState extends State<ProgramIntroView> {
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.program;
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        _Hero(program: p),
        const SizedBox(height: AppConstants.spacingLg),
        if (p.about.isNotEmpty) _Section(icon: Icons.favorite_border_rounded, title: AppStrings.programAbout, body: p.about),
        if (p.howItWorks.isNotEmpty)
          _Section(icon: Icons.route_outlined, title: AppStrings.programHowItWorks, body: p.howItWorks),
        if (p.notes.isNotEmpty) _Notes(notes: p.notes),
        if (p.slogan.isNotEmpty) ...[
          const SizedBox(height: AppConstants.spacingMd),
          Text(
            p.slogan,
            textAlign: TextAlign.center,
            style: AppTextStyles.heading2.copyWith(color: AppColors.gold, height: 1.6),
          ),
        ],
        const SizedBox(height: AppConstants.spacingLg),
        if (p.notes.isNotEmpty)
          CheckboxListTile(
            value: _agreed,
            onChanged: (v) => setState(() => _agreed = v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            activeColor: AppColors.gold,
            checkColor: AppColors.surface,
            side: const BorderSide(color: AppColors.gold),
            title: Text(AppStrings.programAgree, style: AppTextStyles.body),
          ),
        const SizedBox(height: AppConstants.spacingSm),
        CustomButton(
          label: AppStrings.programContinue,
          icon: Icons.arrow_back_rounded,
          width: double.infinity,
          onPressed: _agreed || p.notes.isEmpty ? widget.onContinue : null,
        ),
        const SizedBox(height: AppConstants.spacingLg),
      ],
    );
  }
}

/// Title, short intro and the price / hours badges.
class _Hero extends StatelessWidget {
  final HealthProgram program;

  const _Hero({required this.program});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      gradient: AppColors.emberDarkGradient,
      borderColor: AppColors.gold,
      radius: AppConstants.radiusLg,
      padding: const EdgeInsets.all(AppConstants.spacingLg),
      child: Column(
        children: [
          const Icon(Icons.spa_outlined, size: AppConstants.iconLg, color: AppColors.gold),
          const SizedBox(height: AppConstants.spacingSm),
          Text(program.title, textAlign: TextAlign.center, style: AppTextStyles.heading1.copyWith(color: AppColors.gold)),
          if (program.intro.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacingXs),
            Text(program.intro,
                textAlign: TextAlign.center, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
          ],
          if (program.price.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacingMd),
            Text(
              program.price,
              textAlign: TextAlign.center,
              style: AppTextStyles.heading1.copyWith(fontSize: 34, color: AppColors.gold, fontWeight: FontWeight.bold),
            ),
          ],
          const SizedBox(height: AppConstants.spacingMd),
          // Contact by WhatsApp, and right under it when.
          const _Badge(icon: Icons.chat_outlined, text: AppStrings.programViaWhatsapp),
          if (program.hours.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spacingSm),
            _Badge(icon: Icons.schedule_rounded, text: program.hours),
          ],
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Badge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingSm + 2, vertical: AppConstants.spacingXs + 2),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.goldDark),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppConstants.iconSm, color: AppColors.goldLight),
          const SizedBox(width: AppConstants.spacingXs),
          Flexible(child: Text(text, style: AppTextStyles.caption.copyWith(color: AppColors.textPrimary))),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _Section({required this.icon, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      margin: const EdgeInsets.only(bottom: AppConstants.spacingMd),
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Title(icon: icon, title: title),
          const SizedBox(height: AppConstants.spacingSm),
          Text(body, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, height: 1.9)),
        ],
      ),
    );
  }
}

class _Notes extends StatelessWidget {
  final List<String> notes;

  const _Notes({required this.notes});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      borderColor: AppColors.goldDark,
      margin: const EdgeInsets.only(bottom: AppConstants.spacingMd),
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Title(icon: Icons.info_outline_rounded, title: AppStrings.programNotes),
          const SizedBox(height: AppConstants.spacingSm),
          for (final (i, note) in notes.indexed)
            Padding(
              padding: const EdgeInsets.only(top: AppConstants.spacingSm),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 11,
                    backgroundColor: AppColors.goldDark,
                    child: Text('${i + 1}', style: AppTextStyles.caption.copyWith(color: AppColors.goldLight)),
                  ),
                  const SizedBox(width: AppConstants.spacingSm),
                  Expanded(
                    child: Text(note, style: AppTextStyles.body.copyWith(color: AppColors.textSecondary, height: 1.8)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  final IconData icon;
  final String title;

  const _Title({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: AppConstants.iconMd, color: AppColors.gold),
          const SizedBox(width: AppConstants.spacingSm),
          Text(title, style: AppTextStyles.heading2.copyWith(fontSize: 18)),
        ],
      );
}
