import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants/app_constants.dart';
import '../constants/app_strings.dart';
import '../media/app_image.dart';
import '../media/media_config.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// The Sham Cash receive QR — scanned from another phone, or opened in the
/// browser to save it when paying from this one.
class ShamCashQr extends StatelessWidget {
  final String path;

  const ShamCashQr({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(AppStrings.shamCashScan, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: AppConstants.spacingSm),
        Container(
          width: 230,
          height: 230,
          padding: const EdgeInsets.all(AppConstants.spacingSm),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            border: Border.all(color: AppColors.gold, width: 2),
          ),
          child: AppImage(
            path,
            fit: BoxFit.contain,
            placeholder: const Center(child: Icon(Icons.qr_code_2, size: 96, color: AppColors.surfaceDark)),
          ),
        ),
        TextButton.icon(
          icon: const Icon(Icons.download_outlined, color: AppColors.gold, size: AppConstants.iconMd),
          label: Text(AppStrings.shamCashSaveQr, style: AppTextStyles.caption.copyWith(color: AppColors.gold)),
          onPressed: () => launchUrl(Uri.parse(MediaConfig.url(path)), mode: LaunchMode.externalApplication),
        ),
      ],
    );
  }
}

