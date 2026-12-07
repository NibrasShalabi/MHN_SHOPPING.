import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bar_bottom_border.dart';
import '../widgets/currency_form.dart';

class CurrencyPage extends StatelessWidget {
  const CurrencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceWine,
        elevation: 0,
        bottom: const AppBarBottomBorder(),
        centerTitle: true,
        title: Text(AppStrings.currencyConverter, style: AppTextStyles.heading2),
      ),
      // Top-aligned: ContentWidth centres vertically too, which floated the
      // form mid-screen with nothing above it.
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 640),
          child: const SingleChildScrollView(
            padding: EdgeInsets.all(AppConstants.spacingMd),
            child: CurrencyForm(),
          ),
        ),
      ),
    );
  }
}