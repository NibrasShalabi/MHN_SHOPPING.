import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../constants/app_constants.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hint;
  final String? label;
  final String? errorText;
  final bool obscureText;
  final bool enabled;
  final int maxLines;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final double? radius;

  /// Long forms: a plain border until focused, so the gold marks the field
  /// being filled instead of outlining all of them.
  final bool subtle;

  const CustomTextField({
    super.key,
    this.controller,
    this.hint,
    this.label,
    this.errorText,
    this.obscureText = false,
    this.enabled = true,
    this.maxLines = 1,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.radius,
    this.subtle = false,
  });

  @override
  Widget build(BuildContext context) {
    final r = radius ?? AppConstants.radiusSm;
    return TextField(
      controller: controller,
      obscureText: obscureText,
      enabled: enabled,
      maxLines: maxLines,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: AppTextStyles.body.copyWith(color: AppColors.gold),
      cursorColor: AppColors.goldLight,
      decoration: InputDecoration(
        labelText: label,
        // Gold, not the theme's red: the label floats onto the border, and
        // on a red card (rate the app) red-on-red disappears.
        labelStyle: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
        floatingLabelStyle: AppTextStyles.caption.copyWith(color: AppColors.goldLight),
        hintText: hint,
        errorText: errorText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppColors.flame) : null,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(r),
          borderSide: const BorderSide(color: AppColors.border, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(r),
          borderSide: BorderSide(color: subtle ? AppColors.border : AppColors.gold, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(r),
          borderSide: const BorderSide(color: AppColors.goldLight, width: 1.5),
        ),
      ),
    );
  }
}