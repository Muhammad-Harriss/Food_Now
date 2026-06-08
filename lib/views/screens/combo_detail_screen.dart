// ignore_for_file: deprecated_member_use, unnecessary_underscores

import 'package:flutter/material.dart';
import 'package:food_now/controller/combo_detail_controller.dart';
import 'package:food_now/core/constants/app_image.dart';
import 'package:food_now/core/constants/app_text_style.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../widgets/flavor_radio_widget.dart';
import '../widgets/drink_radio_widget.dart';
import '../widgets/size_selector_widget.dart';


class ComboDetailScreen extends StatelessWidget {
  const ComboDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ComboDetailController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // ── Scrollable content ───────────────────────
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Image + Back + Search ─────────────
                  Stack(
                    children: [
                      Image.asset(
                        AppImages.comboCraze,
                        width      : double.infinity,
                        height     : AppSpacing.itemDetailImageHeight,
                        fit        : BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: AppSpacing.itemDetailImageHeight,
                          color : AppColors.chipUnselected,
                          child : const Icon(
                            Icons.fastfood,
                            size : 60,
                            color: AppColors.textGrey,
                          ),
                        ),
                      ),
                      Positioned(
                        top : 48,
                        left: 16,
                        child: _CircleIconBtn(
                          icon : Icons.arrow_back_ios_new_rounded,
                          onTap: () => Get.back(),
                        ),
                      ),
                      Positioned(
                        top  : 48,
                        right: 16,
                        child: _CircleIconBtn(
                          icon : Icons.search,
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),

                  // ── Detail content ────────────────────
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.screenH),
                    child  : Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // Name
                        Text(
                          'The Combo Craze',
                          style: AppTextStyles.itemTitle,
                        ),

                        const SizedBox(height: AppSpacing.sm),

                        // Rating + Time
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: AppColors.star,
                              size : 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '4.1 — 50 mins',
                              style: AppTextStyles.itemRatingTime,
                            ),
                          ],
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        // ── Flavor + Size row ─────────────
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // Flavor radio
                            Expanded(
                              child: FlavorRadioWidget(
                                flavors  : controller.pizzaFlavors,
                                selected : controller.selectedFlavor.value,
                                onChanged: controller.selectFlavor,
                              ),
                            ),

                            // Size selector
                            SizeSelectorWidget(
                              selectedSize: controller.selectedSize.value,
                              onIncrement : controller.incrementSize,
                              onDecrement : controller.decrementSize,
                            ),

                          ],
                        ),

                        const SizedBox(height: AppSpacing.xl),

                        // ── Drink radio ───────────────────
                        DrinkRadioWidget(
                          drinks   : controller.drinks,
                          selected : controller.selectedDrink.value,
                          onChanged: controller.selectDrink,
                        ),

                      ],
                    )),
                  ),

                ],
              ),
            ),
          ),

          // ── Bottom Buttons ────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child  : Row(
              children: [

                // Price button
                Container(
                  width : 110,
                  height: 52,
                  decoration: BoxDecoration(
                    color       : AppColors.primary,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                  child: const Center(
                    child: Text(
                      '\$20.13',
                      style: AppTextStyles.priceBtn,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Order Now button
                Expanded(
                  child: GestureDetector(
                    onTap: controller.onOrderNow,
                    child: Container(
                      height    : 52,
                      decoration: BoxDecoration(
                        color       : AppColors.btnDark,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusFull,
                        ),
                      ),
                      child: const Center(
                        child: Text(
                          'ORDER NOW',
                          style: AppTextStyles.orderNowBtn,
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
    );
  }
}

class _CircleIconBtn extends StatelessWidget {
  final IconData     icon;
  final VoidCallback onTap;

  const _CircleIconBtn({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width : 38,
        height: 38,
        decoration: BoxDecoration(
          color : Colors.white.withOpacity(0.85),
          shape : BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color     : Colors.black.withOpacity(0.1),
              blurRadius: 6,
            ),
          ],
        ),
        child: Icon(icon, size: 18, color: AppColors.textDark),
      ),
    );
  }
}