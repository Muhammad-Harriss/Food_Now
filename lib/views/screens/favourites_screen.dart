// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/favourites_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import '../widgets/bottom_nav_bar.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouritesController());

    return Scaffold(
      backgroundColor: const Color(0xFFDDDDDD),
      body: SafeArea(
        child: Column(
          children: [

            // ── White rounded card ────────────────────
            Expanded(
              child: Container(
                margin    : const EdgeInsets.only(
                  top  : 10,
                  left : 10,
                  right: 10,
                ),
                decoration: const BoxDecoration(
                  color       : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft : Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  children: [

                    // ── Header ──────────────────────────
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                      child  : Row(
                        children: [

                          // Back button
                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Container(
                              width : 38,
                              height: 38,
                              decoration: BoxDecoration(
                                shape    : BoxShape.circle,
                                color    : Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color     : Colors.black
                                        .withOpacity(0.08),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size : 18,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),

                          // Title
                          Text(
                            'My Favourites',
                            style: AppTextStyles.sectionTitle,
                          ),

                          const Spacer(),

                          // Count badge
                          Obx(() => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical  : 4,
                            ),
                            decoration: BoxDecoration(
                              color       : AppColors.primary
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              '${controller.favouriteIndexes.length} items',
                              style: const TextStyle(
                                fontSize  : 12,
                                fontWeight: FontWeight.w600,
                                color     : AppColors.primary,
                              ),
                            ),
                          )),

                        ],
                      ),
                    ),

                    // ── Content ──────────────────────────
                    Expanded(
                      child: Obx(() {

                        // ── Empty state ─────────────────
                        if (controller.favouriteIndexes.isEmpty) {
                          return _EmptyFavourites();
                        }

                        // ── Favourites list ─────────────
                        return ListView.separated(
                          padding        : const EdgeInsets.fromLTRB(
                            16, 0, 16, 16,
                          ),
                          itemCount      : controller.favouriteIndexes.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder    : (_, listIndex) {

                            // Get the actual food index
                            final foodIndex =
                                controller.favouriteIndexes[listIndex];
                            final item =
                                controller.favouriteItems[listIndex];

                            return _FavouriteCard(
                              name      : item['name'],
                              imagePath : item['image'],
                              rating    : item['rating'],
                              onTap     : () =>
                                  controller.onFoodCardTap(foodIndex),
                              onRemove  : () =>
                                  controller.removeFromFavourites(foodIndex),
                            );
                          },
                        );
                      }),
                    ),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),

      // ── Bottom Nav ──────────────────────────────────────
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }
}

// ── Empty state widget ──────────────────────────────────
class _EmptyFavourites extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // Heart icon
          Container(
            width : 90,
            height: 90,
            decoration: BoxDecoration(
              color : AppColors.primary.withOpacity(0.1),
              shape : BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border_rounded,
              size : 44,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'No Favourites Yet',
            style: TextStyle(
              fontSize  : 20,
              fontWeight: FontWeight.w700,
              color     : AppColors.textDark,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Tap the ❤️ on any food item\nto add it to your favourites',
            textAlign: TextAlign.center,
            style    : AppTextStyles.appBarSubtitle,
          ),

          const SizedBox(height: 28),

          // Go back button
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding   : const EdgeInsets.symmetric(
                horizontal: 32,
                vertical  : 14,
              ),
              decoration: BoxDecoration(
                color       : AppColors.primary,
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                'Browse Food',
                style: AppTextStyles.orderNowBtn,
              ),
            ),
          ),

        ],
      ),
    );
  }
}

// ── Favourite card widget ───────────────────────────────
class _FavouriteCard extends StatelessWidget {
  final String       name;
  final String       imagePath;
  final double       rating;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _FavouriteCard({
    required this.name,
    required this.imagePath,
    required this.rating,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding   : const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color       : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow   : [
            BoxShadow(
              color     : Colors.black.withOpacity(0.07),
              blurRadius: 10,
              offset    : const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [

            // ── Food image ──────────────────────────
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width : 85,
                height: 85,
                color : const Color(0xFFF2F2F2),
                child : Padding(
                  padding: const EdgeInsets.all(6),
                  child  : Image.asset(
                    imagePath,
                    fit         : BoxFit.contain,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.fastfood,
                      color: AppColors.textGrey,
                      size : 36,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // ── Name + Rating ───────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    name,
                    style   : AppTextStyles.itemTitle.copyWith(
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: AppColors.star,
                        size : 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        rating.toString(),
                        style: AppTextStyles.cardRating,
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Order Now button
                  Container(
                    padding   : const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical  : 6,
                    ),
                    decoration: BoxDecoration(
                      color       : AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Text(
                      'Order Now',
                      style: TextStyle(
                        fontSize  : 12,
                        fontWeight: FontWeight.w600,
                        color     : AppColors.primary,
                      ),
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(width: 8),

            // ── Remove heart button ─────────────────
            GestureDetector(
              onTap: onRemove,
              child: Container(
                width : 40,
                height: 40,
                decoration: BoxDecoration(
                  color : AppColors.heart.withOpacity(0.1),
                  shape : BoxShape.circle,
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: AppColors.heart,
                  size : 20,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}