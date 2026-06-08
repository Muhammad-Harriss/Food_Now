// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';
import 'package:food_now/controller/home_controller.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../../core/constants/app_colors.dart';
import '../widgets/bottom_nav_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    final size       = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [

          // ── Gradient background ───────────────────────
          Container(
            width : double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin  : Alignment.topLeft,
                end    : Alignment.bottomRight,
                colors : [
                  Color(0xFF0A2463),
                  Color(0xFF1565C0),
                  Color(0xFF29ABE2),
                  Color(0xFF00BCD4),
                ],
                stops: [0.0, 0.35, 0.7, 1.0],
              ),
            ),
          ),

          // ── Decorative blobs ──────────────────────────
          Positioned(
            top : -60,
            left: -60,
            child: _GlassCircle(size: 220),
          ),

          Positioned(
            top  : size.height * 0.1,
            right: -40,
            child: _GlassCircle(size: 160),
          ),

          // ── Main content ──────────────────────────────
          SafeArea(
            child: Column(
              children: [

                // ── Header ──────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child  : Column(
                    children: [

                      // Top row: logo + avatar
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          // Logo
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'FoodNow 🍔',
                                style: AppTextStyles.appBarTitle.copyWith(
                                  fontSize: 28,
                                  color   : Colors.white,
                                ),
                              ),
                              Text(
                                'Order your favorite food!',
                                style: TextStyle(
                                  fontSize: 13,
                                  color   : Colors.white.withOpacity(0.75),
                                ),
                              ),
                            ],
                          ),

                          // Profile avatar button
                          GestureDetector(
                            onTap: () => Get.to(
                              () => const _ProfilePlaceholder(),
                              transition: Transition.rightToLeft,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(100),
                              child       : BackdropFilter(
                                filter: ImageFilter.blur(
                                  sigmaX: 10,
                                  sigmaY: 10,
                                ),
                                child: Container(
                                  width : 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color : Colors.white.withOpacity(0.15),
                                    shape : BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.4),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      '👤',
                                      style: TextStyle(fontSize: 20),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                        ],
                      ),

                      const SizedBox(height: 16),

                      // Search bar
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child       : BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child : Container(
                            height    : 50,
                            decoration: BoxDecoration(
                              color       : Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(100),
                              border      : Border.all(
                                color: Colors.white.withOpacity(0.3),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [

                                const SizedBox(width: 16),

                                Icon(
                                  Icons.search_rounded,
                                  color: Colors.white.withOpacity(0.7),
                                  size : 22,
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: TextField(
                                    onChanged: controller.onSearchChanged,
                                    style    : const TextStyle(
                                      color   : Colors.white,
                                      fontSize: 14,
                                    ),
                                    decoration: InputDecoration(
                                      hintText      : 'Search for food...',
                                      hintStyle     : TextStyle(
                                        color  : Colors.white.withOpacity(0.5),
                                        fontSize: 14,
                                      ),
                                      border        : InputBorder.none,
                                      enabledBorder : InputBorder.none,
                                      focusedBorder : InputBorder.none,
                                      contentPadding: EdgeInsets.zero,
                                    ),
                                  ),
                                ),

                                // Filter button
                                Container(
                                  margin    : const EdgeInsets.all(6),
                                  width     : 36,
                                  height    : 36,
                                  decoration: BoxDecoration(
                                    color       : Colors.white,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: const Icon(
                                    Icons.tune_rounded,
                                    color: AppColors.primary,
                                    size : 18,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Category chips
                      SizedBox(
                        height: 38,
                        child : ListView.separated(
                          scrollDirection : Axis.horizontal,
                          itemCount       : controller.categories.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 8),
                          itemBuilder: (_, index) => Obx(
                            () {
                              final isSelected =
                                  controller.selectedCategoryIndex.value ==
                                      index;
                              return GestureDetector(
                                onTap: () => controller.selectCategory(index),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding : const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical  : 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color       : isSelected
                                        ? Colors.white
                                        : Colors.white.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(100),
                                    border      : Border.all(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.white.withOpacity(0.3),
                                      width: 1,
                                    ),
                                  ),
                                  child: Text(
                                    controller.categories[index],
                                    style: TextStyle(
                                      fontSize  : 13,
                                      fontWeight: FontWeight.w600,
                                      color     : isSelected
                                          ? AppColors.primary
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── Food grid in glass card ──────────────
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft : Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child : Container(
                        decoration: BoxDecoration(
                          color       : Colors.white.withOpacity(0.13),
                          borderRadius: const BorderRadius.only(
                            topLeft : Radius.circular(32),
                            topRight: Radius.circular(32),
                          ),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.25),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [

                            // Handle bar
                            Container(
                              margin    : const EdgeInsets.only(top: 10),
                              width     : 40,
                              height    : 4,
                              decoration: BoxDecoration(
                                color       : Colors.white.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(100),
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Section title
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Popular Items 🔥',
                                    style: TextStyle(
                                      fontSize  : 18,
                                      fontWeight: FontWeight.w700,
                                      color     : Colors.white,
                                    ),
                                  ),
                                  Text(
                                    'See all',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color   : Colors.white.withOpacity(0.7),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 14),

                            // Food grid
                            Expanded(
                              child: Obx(
                                () => GridView.builder(
                                  padding: const EdgeInsets.fromLTRB(
                                    16, 0, 16, 16,
                                  ),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount  : 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing : 12,
                                    childAspectRatio: 0.82,
                                  ),
                                  itemCount  : controller.foodItems.length,
                                  itemBuilder: (_, index) {
                                    final item = controller.foodItems[index];
                                    return _GlassFoodCard(
                                      name       : item['name'],
                                      imagePath  : item['image'],
                                      rating     : item['rating'],
                                      isFavourite: controller.favouriteIndexes
                                          .contains(index),
                                      onTap    : () =>
                                          controller.onFoodCardTap(index),
                                      onFavTap : () =>
                                          controller.toggleFavourite(index),
                                    );
                                  },
                                ),
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            ),
          ),

        ],
      ),

      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
    );
  }
}

// ── Glass food card ─────────────────────────────────────
class _GlassFoodCard extends StatelessWidget {
  final String       name;
  final String       imagePath;
  final double       rating;
  final bool         isFavourite;
  final VoidCallback onTap;
  final VoidCallback onFavTap;

  const _GlassFoodCard({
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child       : BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child : Container(
            decoration: BoxDecoration(
              color       : Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border      : Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Image
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    child: Container(
                      width : double.infinity,
                      color : Colors.white.withOpacity(0.1),
                      child : Padding(
                        padding: const EdgeInsets.all(8),
                        child  : Image.asset(
                          imagePath,
                          fit         : BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.fastfood,
                            color: Colors.white54,
                            size : 40,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // Name + rating + heart
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child  : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        name,
                        style   : const TextStyle(
                          fontSize  : 13,
                          fontWeight: FontWeight.w600,
                          color     : Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      const SizedBox(height: 4),

                      Row(
                        children: [

                          const Icon(
                            Icons.star_rounded,
                            color: Color(0xFFFFB800),
                            size : 14,
                          ),

                          const SizedBox(width: 3),

                          Text(
                            rating.toString(),
                            style: TextStyle(
                              fontSize: 12,
                              color   : Colors.white.withOpacity(0.8),
                            ),
                          ),

                          const Spacer(),

                          GestureDetector(
                            onTap: onFavTap,
                            child: Icon(
                              isFavourite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: isFavourite
                                  ? const Color(0xFFFF4D4D)
                                  : Colors.white.withOpacity(0.7),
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
        ),
      ),
    );
  }
}

// ── Glass circle blob ───────────────────────────────────
class _GlassCircle extends StatelessWidget {
  final double size;
  const _GlassCircle({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width : size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.06),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
    );
  }
}

// ── Temp placeholder to avoid import issues ─────────────
class _ProfilePlaceholder extends StatelessWidget {
  const _ProfilePlaceholder();

  @override
  Widget build(BuildContext context) => const SizedBox();
}