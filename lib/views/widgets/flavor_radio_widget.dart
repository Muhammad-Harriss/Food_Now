import 'package:flutter/material.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class FlavorRadioWidget extends StatelessWidget {
  final List<String> flavors;
  final String       selected;
  final ValueChanged<String> onChanged;

  const FlavorRadioWidget({
    super.key,
    required this.flavors,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          'Select Pizza Flavors',
          style: AppTextStyles.sliderLabel,
        ),

        const SizedBox(height: AppSpacing.sm),

        ...flavors.map(
          (flavor) => GestureDetector(
            onTap: () => onChanged(flavor),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.xs,
              ),
              child: Row(
                children: [

                  // Radio circle
                  Container(
                    width : 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape  : BoxShape.circle,
                      border : Border.all(
                        color: selected == flavor
                            ? AppColors.primary
                            : AppColors.borderColor,
                        width: 2,
                      ),
                    ),
                    child: selected == flavor
                        ? Center(
                            child: Container(
                              width : 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : null,
                  ),

                  const SizedBox(width: AppSpacing.sm),

                  Text(flavor, style: AppTextStyles.profileFieldValue),

                ],
              ),
            ),
          ),
        ),

      ],
    );
  }
}