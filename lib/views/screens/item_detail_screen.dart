// ignore_for_file: unnecessary_underscores

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../../controller/item_detail_controller.dart';
import '../../core/constants/app_colors.dart';

class ItemDetailScreen extends StatelessWidget {
  const ItemDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ItemDetailController());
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
            child: _GlassCircle(size: 200),
          ),

          Positioned(
            top  : size.height * 0.2,
            right: -40,
            child: _GlassCircle(size: 140),
          ),

          // ── Main content ──────────────────────────────
          SafeArea(
            child: Column(
              children: [

                // ── Top bar ───────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child  : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      // Back button
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: _GlassIconBtn(
                          icon: Icons.arrow_back_ios_new_rounded,
                        ),
                      ),

                      // Search button
                      _GlassIconBtn(icon: Icons.search_rounded),

                    ],
                  ),
                ),

                // ── Food image ────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child  : Center(
                    child: Image.asset(
                      controller.itemImage,
                      height      : size.height * 0.26,
                      fit         : BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.fastfood,
                        size : 80,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                ),

                // ── Glass detail card ─────────────────────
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

                            // Scrollable content
                            Expanded(
                              child: Obx(() => SingleChildScrollView(
                                padding: const EdgeInsets.fromLTRB(
                                  24, 16, 24, 0,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [

                                    // Name + Rating row
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [

                                        // Name
                                        Expanded(
                                          child: Text(
                                            controller.itemName,
                                            style: const TextStyle(
                                              fontSize  : 26,
                                              fontWeight: FontWeight.w700,
                                              color     : Colors.white,
                                            ),
                                          ),
                                        ),

                                        // Rating badge
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          child: BackdropFilter(
                                            filter: ImageFilter.blur(
                                              sigmaX: 5,
                                              sigmaY: 5,
                                            ),
                                            child: Container(
                                              padding: const EdgeInsets
                                                  .symmetric(
                                                horizontal: 10,
                                                vertical  : 5,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withOpacity(0.2),
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                                border: Border.all(
                                                  color: Colors.white
                                                      .withOpacity(0.3),
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.star_rounded,
                                                    color: Color(0xFFFFB800),
                                                    size : 14,
                                                  ),
                                                  const SizedBox(width: 3),
                                                  Text(
                                                    controller.itemRating
                                                        .toString(),
                                                    style: const TextStyle(
                                                      fontSize  : 13,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),

                                      ],
                                    ),

                                    const SizedBox(height: 8),

                                    // Time badge
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.access_time_rounded,
                                          color: Colors.white.withOpacity(0.7),
                                          size : 15,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          controller.itemTime,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color   : Colors.white
                                                .withOpacity(0.7),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 14),

                                    // Description
                                    Text(
                                      controller.description,
                                      style: TextStyle(
                                        fontSize: 13,
                                        color   : Colors.white
                                            .withOpacity(0.75),
                                        height  : 1.6,
                                      ),
                                    ),

                                    const SizedBox(height: 24),

                                    // Spicy + Serving row
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child       : BackdropFilter(
                                        filter: ImageFilter.blur(
                                          sigmaX: 5,
                                          sigmaY: 5,
                                        ),
                                        child: Container(
                                          padding   : const EdgeInsets.all(16),
                                          decoration: BoxDecoration(
                                            color       : Colors.white
                                                .withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            border: Border.all(
                                              color: Colors.white
                                                  .withOpacity(0.2),
                                            ),
                                          ),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [

                                              // Spicy slider
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [

                                                    Text(
                                                      'Spicy Level 🌶️',
                                                      style: TextStyle(
                                                        fontSize  : 13,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: Colors.white
                                                            .withOpacity(0.9),
                                                      ),
                                                    ),

                                                    SliderTheme(
                                                      data: SliderTheme.of(
                                                        context,
                                                      ).copyWith(
                                                        trackHeight:
                                                            4,
                                                        activeTrackColor:
                                                            Colors.white,
                                                        inactiveTrackColor:
                                                            Colors.white
                                                                .withOpacity(
                                                                  0.3,
                                                                ),
                                                        thumbColor:
                                                            Colors.white,
                                                        thumbShape:
                                                            const RoundSliderThumbShape(
                                                          enabledThumbRadius:
                                                              8,
                                                        ),
                                                        overlayColor:
                                                            Colors.white
                                                                .withOpacity(
                                                                  0.2,
                                                                ),
                                                      ),
                                                      child: Slider(
                                                        value    : controller
                                                            .spicyLevel.value,
                                                        min      : 0.0,
                                                        max      : 1.0,
                                                        onChanged: controller
                                                            .onSpicyChanged,
                                                      ),
                                                    ),

                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'Mild',
                                                          style: TextStyle(
                                                            fontSize: 11,
                                                            color  : Colors
                                                                .white
                                                                .withOpacity(
                                                                  0.6,
                                                                ),
                                                          ),
                                                        ),
                                                        Text(
                                                          'Hot',
                                                          style: TextStyle(
                                                            fontSize: 11,
                                                            color  : Colors
                                                                .white
                                                                .withOpacity(
                                                                  0.6,
                                                                ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),

                                                  ],
                                                ),
                                              ),

                                              const SizedBox(width: 20),

                                              // Serving qty
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [

                                                  Text(
                                                    'Serving',
                                                    style: TextStyle(
                                                      fontSize  : 13,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.white
                                                          .withOpacity(0.9),
                                                    ),
                                                  ),

                                                  const SizedBox(height: 12),

                                                  Row(
                                                    children: [

                                                      // Decrement
                                                      GestureDetector(
                                                        onTap: controller
                                                            .decrementQty,
                                                        child: Container(
                                                          width : 30,
                                                          height: 30,
                                                          decoration:
                                                              BoxDecoration(
                                                            color : Colors.white
                                                                .withOpacity(
                                                                  0.2,
                                                                ),
                                                            shape : BoxShape
                                                                .circle,
                                                            border: Border.all(
                                                              color: Colors
                                                                  .white
                                                                  .withOpacity(
                                                                    0.4,
                                                                  ),
                                                            ),
                                                          ),
                                                          child: const Icon(
                                                            Icons.remove,
                                                            color: Colors.white,
                                                            size : 16,
                                                          ),
                                                        ),
                                                      ),

                                                      // Value
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 12,
                                                        ),
                                                        child: Text(
                                                          controller
                                                              .quantity.value
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                            fontSize  : 18,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),

                                                      // Increment
                                                      GestureDetector(
                                                        onTap: controller
                                                            .incrementQty,
                                                        child: Container(
                                                          width : 30,
                                                          height: 30,
                                                          decoration:
                                                              BoxDecoration(
                                                            color : Colors.white,
                                                            shape : BoxShape
                                                                .circle,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color:
                                                                    Colors.black
                                                                        .withOpacity(
                                                                          0.15,
                                                                        ),
                                                                blurRadius: 6,
                                                              ),
                                                            ],
                                                          ),
                                                          child: Icon(
                                                            Icons.add,
                                                            color: AppColors
                                                                .primary,
                                                            size : 16,
                                                          ),
                                                        ),
                                                      ),

                                                    ],
                                                  ),

                                                ],
                                              ),

                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    const SizedBox(height: 24),

                                  ],
                                ),
                              )),
                            ),

                            // ── Bottom buttons ───────────
                            Obx(() => Padding(
                              padding: const EdgeInsets.fromLTRB(
                                20, 8, 20, 24,
                              ),
                              child: Row(
                                children: [

                                  // Price button
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(100),
                                    child       : BackdropFilter(
                                      filter: ImageFilter.blur(
                                        sigmaX: 5,
                                        sigmaY: 5,
                                      ),
                                      child: Container(
                                        width : 110,
                                        height: 54,
                                        decoration: BoxDecoration(
                                          color       : Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          boxShadow   : [
                                            BoxShadow(
                                              color     : Colors.black
                                                  .withOpacity(0.15),
                                              blurRadius: 10,
                                              offset    :
                                                  const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: Text(
                                            '\$${controller.totalPrice.toStringAsFixed(2)}',
                                            style: TextStyle(
                                              fontSize  : 18,
                                              fontWeight: FontWeight.w700,
                                              color     : AppColors.primary,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  // Order Now button
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: controller.onOrderNow,
                                      child: Container(
                                        height    : 54,
                                        decoration: BoxDecoration(
                                          color       : Colors.white
                                              .withOpacity(0.2),
                                          borderRadius:
                                              BorderRadius.circular(100),
                                          border: Border.all(
                                            color: Colors.white
                                                .withOpacity(0.5),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: const Center(
                                          child: Text(
                                            'ORDER NOW 🛒',
                                            style: TextStyle(
                                              fontSize  : 15,
                                              fontWeight: FontWeight.w700,
                                              color     : Colors.white,
                                              letterSpacing: 0.5,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            )),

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

// ── Glass icon button ───────────────────────────────────
class _GlassIconBtn extends StatelessWidget {
  final IconData icon;
  const _GlassIconBtn({required this.icon});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child       : BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child : Container(
          width : 42,
          height: 42,
          decoration: BoxDecoration(
            color : Colors.white.withOpacity(0.15),
            shape : BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
      ),
    );
  }
}