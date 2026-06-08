import 'package:flutter/material.dart';
import 'package:food_now/core/constants/app_text_style.dart';

class SizeSelectorWidget extends StatelessWidget {
  final String       selectedSize;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const SizeSelectorWidget({
    super.key,
    required this.selectedSize,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [

        // ── Label ─────────────────────────────────────
        Text(
          'Size',
          style: AppTextStyles.sliderLabel,
        ),

        const SizedBox(width: 12),

        // ── Reuse QuantitySelector with size string ───
        Row(
          children: [
            _CircleBtnSize(icon: Icons.remove, onTap: onDecrement),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child  : Text(selectedSize, style: AppTextStyles.qtyNumber),
            ),
            _CircleBtnSize(icon: Icons.add, onTap: onIncrement),
          ],
        ),

      ],
    );
  }
}

class _CircleBtnSize extends StatelessWidget {
  final IconData     icon;
  final VoidCallback onTap;

  const _CircleBtnSize({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width : 32,
        height: 32,
        decoration: const BoxDecoration(
          color: Color(0xFF29ABE2),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}