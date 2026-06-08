// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';

class FoodCardWidget extends StatelessWidget {
  final String       name;
  final String       imagePath;
  final double       rating;
  final bool         isFavourite;
  final VoidCallback onTap;
  final VoidCallback onFavTap;

  const FoodCardWidget({
    super.key,
    required this.name,
    required this.imagePath,
    required this.rating,
    required this.isFavourite,
    required this.onTap,
    required this.onFavTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color       : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow   : [
            BoxShadow(
              color     : Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset    : const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize       : MainAxisSize.min,
          children: [

            // ── Light grey image background ─────────
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Container(
                height : 120,
                width  : double.infinity,
                color  : const Color(0xFFF2F2F2), // light grey bg
                child  : Padding(
                  padding: const EdgeInsets.all(8),
                  child  : Image.asset(
                    imagePath,
                    fit         : BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.fastfood,
                      color: Colors.white,
                      size : 40,
                    ),
                  ),
                ),
              ),
            ),

            // ── Name + Rating + Heart ───────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    name,
                    style   : AppTextStyles.cardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.star,
                        size : 15,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        rating.toString(),
                        style: AppTextStyles.cardRating,
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: onFavTap,
                        child: Icon(
                          isFavourite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: AppColors.heart,
                          size : 18,
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}