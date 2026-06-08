import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/confirmation_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import '../../core/constants/app_spacing.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ConfirmationController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.x3l,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.x3l,
              vertical  : AppSpacing.x4l,
            ),
            decoration: BoxDecoration(
              color       : Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              boxShadow   : [
                BoxShadow(
                  color     : Colors.black.withOpacity(0.08),
                  blurRadius: 24,
                  offset    : const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children    : [

                // ── Blue check circle ─────────────────
                Container(
                  width : 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size : 44,
                  ),
                ),

                const SizedBox(height: AppSpacing.xl),

                // ── Done! ─────────────────────────────
                Text(
                  'Done!',
                  style: AppTextStyles.doneTitle,
                ),

                const SizedBox(height: AppSpacing.sm),

                // ── Subtitle ──────────────────────────
                Text(
                  'Your payment was successful.',
                  style    : AppTextStyles.doneSubtitle,
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: AppSpacing.x3l),

                // ── Go Back button ────────────────────
                GestureDetector(
                  onTap: controller.onGoBack,
                  child: Container(
                    width : double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      color       : AppColors.primary,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                    ),
                    child: const Center(
                      child: Text(
                        'Go Back',
                        style: AppTextStyles.orderNowBtn,
                      ),
                    ),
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