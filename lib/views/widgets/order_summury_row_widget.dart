import 'package:flutter/material.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import '../../core/constants/app_spacing.dart';

class OrderSummaryRowWidget extends StatelessWidget {
  final String label;
  final String value;
  final bool   isTotal;

  const OrderSummaryRowWidget({
    super.key,
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child  : Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyles.totalLabel
                : AppTextStyles.summaryLabel,
          ),
          Text(
            value,
            style: isTotal
                ? AppTextStyles.totalValue
                : AppTextStyles.summaryValue,
          ),
        ],
      ),
    );
  }
}