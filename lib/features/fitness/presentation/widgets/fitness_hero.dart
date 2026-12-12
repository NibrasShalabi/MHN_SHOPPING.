import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/fire_sparks.dart';
import '../../../../core/widgets/gold_frame.dart';

/// The fitness banner — emblem and intro — at the top of the supplements page.
class FitnessHero extends StatelessWidget {
  const FitnessHero({super.key});

  @override
  Widget build(BuildContext context) {
    return GoldFrame(
      child: Stack(
        children: [
          const Positioned.fill(child: FireSparks(active: true)),
          Container(
            width: double.infinity, // a Stack child otherwise hugs the corner on wide screens
            padding: const EdgeInsets.all(AppConstants.spacingLg),
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: AppColors.gold.withValues(alpha: 0.45), blurRadius: 22, spreadRadius: 1)],
                  ),
                  child: Image.asset('assets/images/fitness_emblem.png', filterQuality: FilterQuality.medium),
                ),
                const SizedBox(height: AppConstants.spacingMd),
                Text(
                  AppStrings.fitnessIntro,
                  style: AppTextStyles.body.copyWith(color: AppColors.textOnPrimary, height: 1.7),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
