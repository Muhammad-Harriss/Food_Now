import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';

class CategoryChipWidget extends StatelessWidget {
  final String       label;
  final bool         isSelected;
  final VoidCallback onTap;

  const CategoryChipWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration : const Duration(milliseconds: 200),
        padding  : const EdgeInsets.symmetric(
          horizontal: 18,
          vertical  : 8,
        ),
        decoration: BoxDecoration(
          color       : isSelected
              ? AppColors.primary
              : Colors.white,
          borderRadius: BorderRadius.circular(100),
          border      : Border.all(
            color: isSelected
                ? AppColors.primary
                : AppColors.borderColor,
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: isSelected
              ? AppTextStyles.chipSelected
              : AppTextStyles.chipUnselected,
        ),
      ),
    );
  }
}