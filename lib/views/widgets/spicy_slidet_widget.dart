import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';

class SpicySliderWidget extends StatelessWidget {
  final double               value;
  final ValueChanged<double>  onChanged;

  const SpicySliderWidget({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Label
        Text('Spicy', style: AppTextStyles.sliderLabel),

        const SizedBox(height: 6),

        // Slider
        SizedBox(
          height: 28,
          child : SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight       : 4,
              activeTrackColor  : AppColors.sliderActive,
              inactiveTrackColor: AppColors.sliderInactive,
              thumbColor        : AppColors.sliderActive,
              thumbShape        : const RoundSliderThumbShape(
                enabledThumbRadius: 8,
              ),
              overlayShape: const RoundSliderOverlayShape(
                overlayRadius: 14,
              ),
            ),
            child: Slider(
              value   : value,
              min     : 0.0,
              max     : 1.0,
              onChanged: onChanged,
            ),
          ),
        ),

        // Mild / Hot labels
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Mild', style: AppTextStyles.sliderSubLabel),
            Text('Hot',  style: AppTextStyles.sliderSubLabel),
          ],
        ),

      ],
    );
  }
}