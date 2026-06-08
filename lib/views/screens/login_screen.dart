import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import 'dart:ui';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                begin  : Alignment.topLeft,
                end    : Alignment.bottomRight,
                colors : [
                  Color(0xFF0A2463),   // deep navy
                  Color(0xFF1565C0),   // rich blue
                  Color(0xFF29ABE2),   // sky blue
                  Color(0xFF00BCD4),   // cyan
                ],
                stops: [0.0, 0.35, 0.7, 1.0],
              ),
            ),
          ),

          // ── Decorative circles (glassmorphism blobs) ──
          Positioned(
            top : -60,
            left: -60,
            child: _GlassCircle(size: 220),
          ),

          Positioned(
            top  : size.height * 0.15,
            right: -40,
            child: _GlassCircle(size: 160),
          ),

          Positioned(
            bottom: -40,
            left  : size.width * 0.2,
            child : _GlassCircle(size: 200),
          ),

          // ── Food emoji floating decorations ───────────
          Positioned(
            top  : size.height * 0.08,
            right: 30,
            child: const Text('🍔', style: TextStyle(fontSize: 40)),
          ),

          Positioned(
            top : size.height * 0.18,
            left: 20,
            child: const Text('🍕', style: TextStyle(fontSize: 30)),
          ),

          Positioned(
            top  : size.height * 0.28,
            right: 60,
            child: const Text('🌮', style: TextStyle(fontSize: 24)),
          ),

          // ── Main content ──────────────────────────────
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child  : Column(
                  children: [

                    SizedBox(height: size.height * 0.08),

                    // ── Logo section ─────────────────────
                    Column(
                      children: [

                        // App icon circle
                        Container(
                          width : 80,
                          height: 80,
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
                              '🍔',
                              style: TextStyle(fontSize: 36),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // FoodNow text
                        Text(
                          'FoodNow',
                          style: AppTextStyles.appBarTitle.copyWith(
                            fontSize  : 44,
                            color     : Colors.white,
                            shadows   : [
                              Shadow(
                                color : Colors.black.withOpacity(0.2),
                                offset: const Offset(0, 3),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          'Delicious food, delivered fast 🚀',
                          style: TextStyle(
                            fontSize: 14,
                            color   : Colors.white.withOpacity(0.85),
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                      ],
                    ),

                    SizedBox(height: size.height * 0.05),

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

                              // Welcome text
                              const Text(
                                'Welcome Back! 👋',
                                style: TextStyle(
                                  fontSize  : 24,
                                  fontWeight: FontWeight.w700,
                                  color     : Colors.white,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                'Sign in to order your favorites',
                                style: TextStyle(
                                  fontSize: 13,
                                  color   : Colors.white.withOpacity(0.75),
                                ),
                              ),

                              const SizedBox(height: 28),

                              // Email field
                              _GlassField(
                                hint      : 'Email address',
                                icon      : Icons.email_outlined,
                                controller: controller.loginEmailCtrl,
                                keyboard  : TextInputType.emailAddress,
                              ),

                              const SizedBox(height: 14),

                              // Password field
                              Obx(() => _GlassField(
                                hint      : 'Password',
                                icon      : Icons.lock_outline,
                                controller: controller.loginPasswordCtrl,
                                isPassword: true,
                                isObscure : controller.showLoginPassword.value,
                                onToggle  : () =>
                                    controller.showLoginPassword.toggle(),
                              )),

                              const SizedBox(height: 28),

                              // Login button
                              Obx(() => GestureDetector(
                                onTap: controller.isLoading.value
                                    ? null
                                    : controller.login,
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
                                            'Login',
                                            style: TextStyle(
                                              fontSize  : 16,
                                              fontWeight: FontWeight.w700,
                                              color     : AppColors.primary,
                                            ),
                                          ),
                                  ),
                                ),
                              )),

                              const SizedBox(height: 20),

                              // Divider
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color    : Colors.white.withOpacity(0.3),
                                      thickness: 1,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      'or',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.7),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color    : Colors.white.withOpacity(0.3),
                                      thickness: 1,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // Sign up outlined button
                              GestureDetector(
                                onTap: () => Get.toNamed('/signup'),
                                child: Container(
                                  width : double.infinity,
                                  height: 54,
                                  decoration: BoxDecoration(
                                    color       : Colors.transparent,
                                    borderRadius: BorderRadius.circular(100),
                                    border      : Border.all(
                                      color: Colors.white.withOpacity(0.7),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      'Create an Account',
                                      style: TextStyle(
                                        fontSize  : 15,
                                        fontWeight: FontWeight.w600,
                                        color     : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Sign up link
                    GestureDetector(
                      onTap: () => Get.toNamed('/signup'),
                      child: RichText(
                        text: TextSpan(
                          text : "Don't have an account? ",
                          style: TextStyle(
                            color  : Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text : 'Sign Up',
                              style: const TextStyle(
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

// ── Glass text field ────────────────────────────────────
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
              color    : Colors.white,
              fontSize : 14,
            ),
            decoration: InputDecoration(
              hintText      : hint,
              hintStyle     : TextStyle(
                color   : Colors.white.withOpacity(0.55),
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
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}