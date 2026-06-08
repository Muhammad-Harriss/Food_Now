import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import 'dart:ui';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());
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
                begin  : Alignment.topRight,
                end    : Alignment.bottomLeft,
                colors : [
                  Color(0xFF00BCD4),   // cyan
                  Color(0xFF29ABE2),   // sky blue
                  Color(0xFF1565C0),   // rich blue
                  Color(0xFF0A2463),   // deep navy
                ],
                stops: [0.0, 0.3, 0.65, 1.0],
              ),
            ),
          ),

          // ── Decorative blobs ──────────────────────────
          Positioned(
            top  : -40,
            right: -40,
            child: _GlassCircle(size: 180),
          ),

          Positioned(
            top : size.height * 0.1,
            left: -50,
            child: _GlassCircle(size: 150),
          ),

          Positioned(
            bottom: -60,
            right : size.width * 0.1,
            child : _GlassCircle(size: 220),
          ),

          // ── Food emojis ───────────────────────────────
          Positioned(
            top  : size.height * 0.05,
            left : 30,
            child: const Text('🍕', style: TextStyle(fontSize: 36)),
          ),

          Positioned(
            top  : size.height * 0.12,
            right: 25,
            child: const Text('🥗', style: TextStyle(fontSize: 28)),
          ),

          Positioned(
            top  : size.height * 0.2,
            left : 60,
            child: const Text('🍟', style: TextStyle(fontSize: 22)),
          ),

          // ── Main content ──────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child  : Column(
                children: [

                  SizedBox(height: size.height * 0.04),

                  // ── Top row: back + logo ──────────────
                  Row(
                    children: [

                      // Back button
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child       : BackdropFilter(
                            filter: ImageFilter.blur(
                              sigmaX: 10,
                              sigmaY: 10,
                            ),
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
                              child: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size : 18,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Logo
                      Text(
                        'FoodNow 🍔',
                        style: AppTextStyles.appBarTitle.copyWith(
                          fontSize: 24,
                          color   : Colors.white,
                        ),
                      ),

                    ],
                  ),

                  SizedBox(height: size.height * 0.04),

                  // ── Header ────────────────────────────
                  Column(
                    children: [

                      Container(
                        width : 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color : Colors.white.withOpacity(0.15),
                          shape : BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withOpacity(0.4),
                            width: 2,
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            '🎉',
                            style: TextStyle(fontSize: 32),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        'Join FoodNow!',
                        style: TextStyle(
                          fontSize  : 32,
                          fontWeight: FontWeight.w700,
                          color     : Colors.white,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'Create your account & start ordering 🚀',
                        style: TextStyle(
                          fontSize: 13,
                          color   : Colors.white.withOpacity(0.8),
                        ),
                      ),

                    ],
                  ),

                  SizedBox(height: size.height * 0.04),

                  // ── Glass card ────────────────────────
                  ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child       : BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child : Container(
                        padding   : const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color       : Colors.white.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(28),
                          border      : Border.all(
                            color: Colors.white.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const Text(
                              'Your Details',
                              style: TextStyle(
                                fontSize  : 20,
                                fontWeight: FontWeight.w700,
                                color     : Colors.white,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              'Fill in the fields below to get started',
                              style: TextStyle(
                                fontSize: 13,
                                color   : Colors.white.withOpacity(0.7),
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Full Name
                            _GlassField(
                              hint      : 'Full Name',
                              icon      : Icons.person_outline,
                              controller: controller.signupNameCtrl,
                            ),

                            const SizedBox(height: 12),

                            // Email
                            _GlassField(
                              hint      : 'Email address',
                              icon      : Icons.email_outlined,
                              controller: controller.signupEmailCtrl,
                              keyboard  : TextInputType.emailAddress,
                            ),

                            const SizedBox(height: 12),

                            // Delivery Address
                            _GlassField(
                              hint      : 'Delivery Address',
                              icon      : Icons.location_on_outlined,
                              controller: controller.signupAddressCtrl,
                            ),

                            const SizedBox(height: 12),

                            // Password
                            Obx(() => _GlassField(
                              hint      : 'Password (min 6 chars)',
                              icon      : Icons.lock_outline,
                              controller: controller.signupPasswordCtrl,
                              isPassword: true,
                              isObscure : controller.showSignupPassword.value,
                              onToggle  : () =>
                                  controller.showSignupPassword.toggle(),
                            )),

                            const SizedBox(height: 28),

                            // Create Account button
                            Obx(() => GestureDetector(
                              onTap: controller.isLoading.value
                                  ? null
                                  : controller.signup,
                              child: Container(
                                width : double.infinity,
                                height: 54,
                                decoration: BoxDecoration(
                                  color       : Colors.white,
                                  borderRadius: BorderRadius.circular(100),
                                  boxShadow   : [
                                    BoxShadow(
                                      color     : Colors.black
                                          .withOpacity(0.2),
                                      blurRadius: 12,
                                      offset    : const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: controller.isLoading.value
                                      ? const SizedBox(
                                          width : 24,
                                          height: 24,
                                          child : CircularProgressIndicator(
                                            color      : AppColors.primary,
                                            strokeWidth: 2.5,
                                          ),
                                        )
                                      : Text(
                                          'Create Account 🎉',
                                          style: TextStyle(
                                            fontSize  : 16,
                                            fontWeight: FontWeight.w700,
                                            color     : AppColors.primary,
                                          ),
                                        ),
                                ),
                              ),
                            )),

                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Already have account link
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: RichText(
                      text: TextSpan(
                        text : 'Already have an account? ',
                        style: TextStyle(
                          color  : Colors.white.withOpacity(0.8),
                          fontSize: 14,
                        ),
                        children: [
                          const TextSpan(
                            text : 'Login',
                            style: TextStyle(
                              color     : Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize  : 14,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}

// ── Reused widgets ──────────────────────────────────────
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

class _GlassField extends StatelessWidget {
  final String                hint;
  final IconData              icon;
  final TextEditingController controller;
  final bool                  isPassword;
  final bool                  isObscure;
  final TextInputType         keyboard;
  final VoidCallback?         onToggle;

  const _GlassField({
    required this.hint,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    this.isObscure  = false,
    this.keyboard   = TextInputType.text,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child       : BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child : Container(
          height    : 54,
          decoration: BoxDecoration(
            color       : Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
            border      : Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: TextField(
            controller  : controller,
            obscureText : isPassword && !isObscure,
            keyboardType: keyboard,
            style       : const TextStyle(
              color   : Colors.white,
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText      : hint,
              hintStyle     : TextStyle(
                color  : Colors.white.withOpacity(0.55),
                fontSize: 14,
              ),
              prefixIcon    : Icon(
                icon,
                color: Colors.white.withOpacity(0.7),
                size : 20,
              ),
              suffixIcon    : isPassword
                  ? GestureDetector(
                      onTap: onToggle,
                      child: Icon(
                        isObscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.white.withOpacity(0.7),
                        size : 20,
                      ),
                    )
                  : null,
              border        : InputBorder.none,
              enabledBorder : InputBorder.none,
              focusedBorder : InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ),
    );
  }
}