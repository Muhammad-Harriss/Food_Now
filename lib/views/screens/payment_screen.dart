// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:food_now/views/widgets/order_summury_row_widget.dart';
import 'package:food_now/views/widgets/payment_method_title_widget.dart';
import 'package:get/get.dart';
import '../../controller/payment_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import '../../core/constants/app_spacing.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // ── App Bar ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenH,
                vertical  : AppSpacing.md,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 22,
                    ),
                  ),
                  const Spacer(),
                  const Icon(Icons.search, size: 24),
                ],
              ),
            ),

            // ── Scrollable Body ──────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: AppSpacing.sm),

                    // Order Summary title
                    Text(
                      'Order Summary',
                      style: AppTextStyles.sectionTitle,
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Summary rows ─────────────────────
                    OrderSummaryRowWidget(
                      label: 'Order',
                      value: '\$${controller.orderPrice.toStringAsFixed(2)}',
                    ),

                    OrderSummaryRowWidget(
                      label: 'Tax',
                      value: '\$${controller.tax.toStringAsFixed(2)}',
                    ),

                    OrderSummaryRowWidget(
                      label: 'Delivery Fee',
                      value: '\$${controller.deliveryFee.toStringAsFixed(2)}',
                    ),

                    const Divider(height: 28),

                    // Total
                    OrderSummaryRowWidget(
                      label  : 'Total:',
                      value  : '\$${controller.total.toStringAsFixed(2)}',
                      isTotal: true,
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    // Estimated delivery time
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Estimated Delivery Time:',
                          style: AppTextStyles.deliveryTime,
                        ),
                        Text(
                          controller.estimatedTime,
                          style: AppTextStyles.deliveryTime,
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.x3l),

                    // Payment Methods title
                    Text(
                      'Payment Methods',
                      style: AppTextStyles.sectionTitle,
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    // ── Payment method tiles ──────────────
                    Obx(() => Column(
                      children: controller.paymentMethods.map((method) {
                        return PaymentMethodTileWidget(
                          label      : method['label'],
                          methodId   : method['id'],
                          selectedId : controller.selectedMethod.value,
                          onTap      : () =>
                              controller.selectMethod(method['id']),
                          leadingIcon: _PaymentIcon(type: method['icon']),
                        );
                      }).toList(),
                    )),

                    const SizedBox(height: AppSpacing.xl),

                  ],
                ),
              ),
            ),

            // ── Pay Now Button ────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              child  : GestureDetector(
                onTap: controller.onPayNow,
                child: Container(
                  width : double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    color       : AppColors.btnDark,
                    borderRadius: BorderRadius.circular(
                      AppSpacing.radiusFull,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Pay Now',
                      style: AppTextStyles.orderNowBtn,
                    ),
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// ── Payment icon builder ────────────────────────────────
class _PaymentIcon extends StatelessWidget {
  final String type;
  const _PaymentIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case 'cash':
        return Container(
          width : 40,
          height: 28,
          decoration: BoxDecoration(
            color       : Colors.green.shade700,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Icon(
            Icons.delivery_dining,
            color: Colors.white,
            size : 20,
          ),
        );

      case 'visa':
        return Container(
          width : 50,
          height: 28,
          decoration: BoxDecoration(
            color       : Colors.white,
            borderRadius: BorderRadius.circular(6),
            border      : Border.all(color: AppColors.borderColor),
          ),
          child: const Center(
            child: Text(
              'VISA',
              style: TextStyle(
                fontSize  : 13,
                fontWeight: FontWeight.w800,
                color     : Color(0xFF1A1F71),
              ),
            ),
          ),
        );

      case 'master':
        return SizedBox(
          width : 44,
          height: 28,
          child : Stack(
            children: [
              Positioned(
                left: 0,
                child: Container(
                  width : 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEB001B),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Positioned(
                left: 14,
                child: Container(
                  width : 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF79E1B).withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        );

      default:
        return const Icon(Icons.payment);
    }
  }
}