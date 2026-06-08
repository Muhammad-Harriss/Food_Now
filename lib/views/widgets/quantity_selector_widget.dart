import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';

class QuantitySelectorWidget extends StatelessWidget {
  final int          value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const QuantitySelectorWidget({
    super.key,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children    : [

        // Decrement
        _CircleBtn(
          icon : Icons.remove,
          onTap: onDecrement,
        ),

        // Value
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child  : Text(
            value.toString(),
            style: AppTextStyles.qtyNumber,
          ),
        ),

        // Increment
        _CircleBtn(
          icon : Icons.add,
          onTap: onIncrement,
        ),

      ],
    );
  }
}

class _CircleBtn extends StatelessWidget {
  final IconData     icon;
  final VoidCallback onTap;

  const _CircleBtn({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width : 30,
        height: 30,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size : 16,
        ),
      ),
    );
  }
}