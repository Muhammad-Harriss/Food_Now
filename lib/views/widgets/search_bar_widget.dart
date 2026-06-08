import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';

class SearchBarWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const SearchBarWidget({
    super.key,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        // ── Search Input ──────────────────────────────
        Expanded(
          child: Container(
            height    : 48,
            decoration: BoxDecoration(
              color       : Colors.white,
              borderRadius: BorderRadius.circular(100),
              border      : Border.all(
                color: AppColors.borderColor,
                width: 1.2,
              ),
            ),
            child: TextField(
              onChanged : onChanged,
              style     : const TextStyle(
                fontSize : 14,
                color    : AppColors.textDark,
              ),
              decoration: InputDecoration(
                hintText    : 'Search',
                hintStyle   : AppTextStyles.searchHint,
                prefixIcon  : const Icon(
                  Icons.search,
                  color: AppColors.textGrey,
                  size : 22,
                ),
                border         : InputBorder.none,
                enabledBorder  : InputBorder.none,
                focusedBorder  : InputBorder.none,
                contentPadding : const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        // ── Filter Button ─────────────────────────────
        Container(
          width : 48,
          height: 48,
          decoration: BoxDecoration(
            color       : AppColors.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.tune_rounded,
            color: Colors.white,
            size : 22,
          ),
        ),

      ],
    );
  }
}