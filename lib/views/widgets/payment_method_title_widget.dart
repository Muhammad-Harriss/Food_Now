import 'package:flutter/material.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class PaymentMethodTileWidget extends StatelessWidget {
  final String       label;
  final String       methodId;
  final String       selectedId;
  final Widget       leadingIcon;
  final VoidCallback onTap;

  const PaymentMethodTileWidget({
    super.key,
    required this.label,
    required this.methodId,
    required this.selectedId,
    required this.leadingIcon,
    required this.onTap,
  });

  bool get isSelected => methodId == selectedId;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration  : const Duration(milliseconds: 200),
        margin    : const EdgeInsets.only(bottom: AppSpacing.sm),
        padding   : const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical  : AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color       : isSelected
              ? AppColors.paymentSelected
              : Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border      : Border.all(
            color: isSelected
                ? AppColors.paymentSelected
                : AppColors.borderColor,
          ),
        ),
        child: Row(
          children: [

            // ── Leading icon ──────────────────────────
            leadingIcon,

            const SizedBox(width: AppSpacing.md),

            // ── Label ─────────────────────────────────
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.paymentMethodLabel.copyWith(
                  color: isSelected ? Colors.white : AppColors.textDark,
                ),
              ),
            ),

            // ── Check icon ────────────────────────────
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: Colors.white,
                size : 22,
              ),

          ],
        ),
      ),
    );
  }
}