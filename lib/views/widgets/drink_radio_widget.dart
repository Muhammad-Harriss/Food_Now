import 'package:flutter/material.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

class DrinkRadioWidget extends StatelessWidget {
  final List<String>         drinks;
  final String               selected;
  final ValueChanged<String> onChanged;

  const DrinkRadioWidget({
    super.key,
    required this.drinks,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          'Select Drink',
          style: AppTextStyles.sliderLabel,
        ),

        const SizedBox(height: AppSpacing.sm),

        ...drinks.map(
          (drink) => GestureDetector(
            onTap: () => onChanged(drink),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppSpacing.xs,
              ),
              child: Row(
                children: [

                  Container(
                    width : 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape : BoxShape.circle,
                      border: Border.all(
                        color: selected == drink
                            ? AppColors.primary
                            : AppColors.borderColor,
                        width: 2,
                      ),
                    ),
                    child: selected == drink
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

                  Text(drink, style: AppTextStyles.profileFieldValue),

                ],
              ),
            ),
          ),
        ),

      ],
    );
  }
}