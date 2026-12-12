import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/syrian_governorates.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/custom/custom_button.dart';
import '../../../../core/widgets/custom/custom_dropdown.dart';
import '../../../../core/widgets/custom/custom_text_field.dart';
import '../../domain/entities/delivery_details.dart';

/// Asked right before the order is placed: where it goes, and two notes the
/// customer must tick (no returns after paying; Al-Qadmous collects the
/// delivery fee on receipt). Resolves to the details, or null if dismissed.
Future<DeliveryDetails?> showDeliveryDetailsSheet(BuildContext context, DeliveryDetails initial) =>
    showModalBottomSheet<DeliveryDetails>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceWine,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppConstants.radiusXl)),
      ),
      builder: (_) => _DeliverySheet(initial: initial),
    );

class _DeliverySheet extends StatefulWidget {
  final DeliveryDetails initial;

  const _DeliverySheet({required this.initial});

  @override
  State<_DeliverySheet> createState() => _DeliverySheetState();
}

class _DeliverySheetState extends State<_DeliverySheet> {
  late String? _governorate =
      SyrianGovernorates.all.contains(widget.initial.governorate) ? widget.initial.governorate : null;
  late final _address = TextEditingController(text: widget.initial.address);
  late final _phone = TextEditingController(text: widget.initial.phone);
  bool _dataOk = false;
  bool _qadmousOk = false;

  @override
  void dispose() {
    _address.dispose();
    _phone.dispose();
    super.dispose();
  }

  DeliveryDetails get _details =>
      DeliveryDetails(governorate: _governorate ?? '', address: _address.text.trim(), phone: _phone.text.trim());

  @override
  Widget build(BuildContext context) {
    final ready = _details.isComplete && _dataOk && _qadmousOk;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppStrings.deliveryDetails, textAlign: TextAlign.center, style: AppTextStyles.heading2),
              const SizedBox(height: AppConstants.spacingLg),
              CustomDropdown<String>(
                label: AppStrings.governorate,
                value: _governorate,
                items: SyrianGovernorates.all,
                onChanged: (g) => setState(() => _governorate = g),
              ),
              const SizedBox(height: AppConstants.spacingMd),
              CustomTextField(
                controller: _address,
                label: AppStrings.deliveryAddress,
                hint: AppStrings.deliveryAddressHint,
                maxLines: 2,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppConstants.spacingMd),
              CustomTextField(
                controller: _phone,
                label: AppStrings.deliveryPhone,
                keyboardType: TextInputType.phone,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: AppConstants.spacingLg),
              _Note(
                value: _dataOk,
                icon: Icons.fact_check_outlined,
                text: AppStrings.deliveryConfirmData,
                onChanged: (v) => setState(() => _dataOk = v),
              ),
              const SizedBox(height: AppConstants.spacingSm),
              _Note(
                value: _qadmousOk,
                icon: Icons.local_shipping_outlined,
                text: AppStrings.deliveryConfirmQadmous,
                onChanged: (v) => setState(() => _qadmousOk = v),
              ),
              const SizedBox(height: AppConstants.spacingLg),
              if (!_details.isComplete)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppConstants.spacingSm),
                  child: Text(AppStrings.deliveryIncomplete,
                      textAlign: TextAlign.center, style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary)),
                ),
              CustomButton(
                label: AppStrings.deliveryContinue,
                icon: Icons.check_rounded,
                width: double.infinity,
                onPressed: ready ? () => Navigator.pop(context, _details) : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A note the customer has to tick — boxed and gold so it reads as important.
class _Note extends StatelessWidget {
  final bool value;
  final IconData icon;
  final String text;
  final ValueChanged<bool> onChanged;

  const _Note({required this.value, required this.icon, required this.text, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      onTap: () => onChanged(!value),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spacingSm),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          border: Border.all(color: value ? AppColors.gold : AppColors.goldDark, width: value ? 1.5 : 1),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: AppColors.gold,
              checkColor: AppColors.surface,
              side: const BorderSide(color: AppColors.gold),
            ),
            Icon(icon, size: AppConstants.iconMd, color: AppColors.gold),
            const SizedBox(width: AppConstants.spacingSm),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: AppConstants.spacingXs),
                child: Text(text, style: AppTextStyles.body.copyWith(height: 1.7)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
