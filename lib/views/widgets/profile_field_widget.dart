import 'package:flutter/material.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class ProfileFieldWidget extends StatelessWidget {
  final String        label;
  final String        value;
  final bool          isEditing;
  final bool          isPassword;
  final TextEditingController? controller;
  final ValueChanged<String>?  onChanged;

  const ProfileFieldWidget({
    super.key,
    required this.label,
    required this.value,
    this.isEditing   = false,
    this.isPassword  = false,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin    : const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border      : Border.all(color: AppColors.borderColor),
      ),
      child: TextField(
        controller    : controller,
        enabled       : isEditing,
        obscureText   : isPassword && !isEditing,
        onChanged     : onChanged,
        style         : AppTextStyles.profileFieldValue,
        decoration    : InputDecoration(
          labelText     : label,
          labelStyle    : AppTextStyles.profileFieldLabel,
          border        : InputBorder.none,
          enabledBorder : InputBorder.none,
          focusedBorder : InputBorder.none,
          disabledBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical  : AppSpacing.md,
          ),
        ),
      ),
    );
  }
}