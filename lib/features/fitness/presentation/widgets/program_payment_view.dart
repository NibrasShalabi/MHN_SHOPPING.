import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom/custom_button.dart';
import '../../../../core/widgets/custom/custom_text_field.dart';
import '../../../../core/widgets/sham_cash_qr.dart';
import '../../../../core/widgets/surface_card.dart';
import '../../domain/entities/program_submission.dart';

/// After the form: pay the program by Sham Cash and send the transaction
/// number. The coach opens once the admin confirms it.
class ProgramPaymentView extends StatefulWidget {
  final ProgramSubmission submission;
  final String? shamCashQr;
  final bool paying;
  final ValueChanged<String> onPay;

  const ProgramPaymentView({
    super.key,
    required this.submission,
    required this.shamCashQr,
    required this.paying,
    required this.onPay,
  });

  @override
  State<ProgramPaymentView> createState() => _ProgramPaymentViewState();
}

class _ProgramPaymentViewState extends State<ProgramPaymentView> {
  final _txid = TextEditingController();

  @override
  void dispose() {
    _txid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.submission;
    return ListView(
      padding: const EdgeInsets.all(AppConstants.spacingMd),
      children: [
        Text(AppStrings.programPayTitle, textAlign: TextAlign.center, style: AppTextStyles.heading2),
        const SizedBox(height: AppConstants.spacingXs),
        Text(AppStrings.programPayHint,
            textAlign: TextAlign.center, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, height: 1.7)),
        const SizedBox(height: AppConstants.spacingLg),
        if (s.payment == ProgramPayment.rejected && s.rejectReason != null) ...[
          SurfaceCard(
            borderColor: AppColors.error,
            child: Text(s.rejectReason!, style: AppTextStyles.body.copyWith(color: AppColors.error)),
          ),
          const SizedBox(height: AppConstants.spacingMd),
        ],
        SurfaceCard(
          gradient: AppColors.emberDarkGradient,
          borderColor: AppColors.gold,
          radius: AppConstants.radiusLg,
          padding: const EdgeInsets.all(AppConstants.spacingLg),
          child: Column(
            children: [
              Text(AppStrings.amountDue, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
              Text('\$${(s.amount ?? 0).toStringAsFixed(2)}',
                  style: AppTextStyles.heading1.copyWith(fontSize: 36, color: AppColors.gold)),
              if (widget.shamCashQr case final qr?) ...[
                const SizedBox(height: AppConstants.spacingMd),
                ShamCashQr(path: qr),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppConstants.spacingLg),
        CustomTextField(
          controller: _txid,
          label: AppStrings.shamCashTxid,
          hint: AppStrings.shamCashTxidHint,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: AppConstants.spacingMd),
        CustomButton(
          label: AppStrings.programPaySend,
          icon: Icons.send_outlined,
          width: double.infinity,
          isLoading: widget.paying,
          onPressed: _txid.text.trim().isEmpty ? null : () => widget.onPay(_txid.text.trim()),
        ),
      ],
    );
  }
}
