import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../../controller/profile_controller.dart';
import '../../core/constants/app_colors.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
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
            top  : size.height * 0.15,
            right: -40,
            child: _GlassCircle(size: 160),
          ),

          Positioned(
            bottom: -40,
            left  : size.width * 0.2,
            child : _GlassCircle(size: 200),
          ),

          // ── Food emoji decorations ─────────────────────
          Positioned(
            top  : size.height * 0.06,
            right: 30,
            child: const Text('🍔', style: TextStyle(fontSize: 32)),
          ),

          Positioned(
            top : size.height * 0.14,
            left: 20,
            child: const Text('🍕', style: TextStyle(fontSize: 24)),
          ),

          // ── Main content ──────────────────────────────
          Obx(() {

            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child  : Column(
                  children: [

                    const SizedBox(height: 16),

                    // ── Top bar ───────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        // Back button
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: _GlassIconBtn(
                            icon: Icons.arrow_back_ios_new_rounded,
                          ),
                        ),

                        // Title
                        const Text(
                          'My Profile',
                          style: TextStyle(
                            fontSize  : 20,
                            fontWeight: FontWeight.w700,
                            color     : Colors.white,
                          ),
                        ),

                        // Settings button
                        _GlassIconBtn(icon: Icons.settings_outlined),

                      ],
                    ),

                    const SizedBox(height: 32),

                    // ── Avatar section ────────────────────
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [

                        // Avatar circle
                        Container(
                          width : 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape : BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color     : Colors.black.withOpacity(0.2),
                                blurRadius: 16,
                                offset    : const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ClipOval(
                            child: Container(
                              color: Colors.white.withOpacity(0.2),
                              child: const Center(
                                child: Text(
                                  '👤',
                                  style: TextStyle(fontSize: 44),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Edit avatar button
                        Container(
                          width : 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color : Colors.white,
                            shape : BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color     : Colors.black.withOpacity(0.15),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.camera_alt_outlined,
                            size : 16,
                            color: AppColors.primary,
                          ),
                        ),

                      ],
                    ),

                    const SizedBox(height: 14),

                    // ── Name ──────────────────────────────
                    Text(
                      controller.userName.value.isEmpty
                          ? 'User'
                          : controller.userName.value,
                      style: const TextStyle(
                        fontSize  : 22,
                        fontWeight: FontWeight.w700,
                        color     : Colors.white,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // ── Email ─────────────────────────────
                    Text(
                      controller.userEmail.value,
                      style: TextStyle(
                        fontSize: 13,
                        color   : Colors.white.withOpacity(0.75),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ── Profile info glass card ───────────
                    ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child       : BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child : Container(
                          padding   : const EdgeInsets.all(24),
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

                              // Card title row
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Personal Info',
                                    style: TextStyle(
                                      fontSize  : 18,
                                      fontWeight: FontWeight.w700,
                                      color     : Colors.white,
                                    ),
                                  ),
                                  // Edit / Save toggle
                                  GestureDetector(
                                    onTap: controller.isEditing.value
                                        ? controller.saveProfile
                                        : controller.toggleEditMode,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical  : 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color       : controller.isEditing.value
                                            ? Colors.white
                                            : Colors.white.withOpacity(0.2),
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        border: Border.all(
                                          color: Colors.white.withOpacity(0.5),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            controller.isEditing.value
                                                ? Icons.check_rounded
                                                : Icons.edit_outlined,
                                            size : 14,
                                            color: controller.isEditing.value
                                                ? AppColors.primary
                                                : Colors.white,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            controller.isEditing.value
                                                ? 'Save'
                                                : 'Edit',
                                            style: TextStyle(
                                              fontSize  : 13,
                                              fontWeight: FontWeight.w600,
                                              color     : controller
                                                      .isEditing.value
                                                  ? AppColors.primary
                                                  : Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),

                              // Name field
                              _GlassField(
                                label     : 'Full Name',
                                icon      : Icons.person_outline,
                                controller: controller.nameCtrl,
                                isEditing : controller.isEditing.value,
                              ),

                              const SizedBox(height: 12),

                              // Email field (read only)
                              _GlassField(
                                label     : 'Email',
                                icon      : Icons.email_outlined,
                                controller: controller.emailCtrl,
                                isEditing : false,
                              ),

                              const SizedBox(height: 12),

                              // Address field
                              _GlassField(
                                label     : 'Delivery Address',
                                icon      : Icons.location_on_outlined,
                                controller: controller.addressCtrl,
                                isEditing : controller.isEditing.value,
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── Menu glass card ───────────────────
                    ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child       : BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                        child : Container(
                          decoration: BoxDecoration(
                            color       : Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(28),
                            border      : Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            children: [

                              _GlassMenuRow(
                                icon : Icons.payment_outlined,
                                title: 'Payment Details',
                                emoji: '💳',
                                onTap: () {},
                              ),

                              Divider(
                                color : Colors.white.withOpacity(0.15),
                                height: 1,
                                indent: 20,
                                endIndent: 20,
                              ),

                              _GlassMenuRow(
                                icon : Icons.history_rounded,
                                title: 'Order History',
                                emoji: '📦',
                                onTap: () {},
                              ),

                              Divider(
                                color : Colors.white.withOpacity(0.15),
                                height: 1,
                                indent: 20,
                                endIndent: 20,
                              ),

                              _GlassMenuRow(
                                icon : Icons.favorite_border_rounded,
                                title: 'My Favourites',
                                emoji: '❤️',
                                onTap: () => Get.toNamed('/favourites'),
                              ),

                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── Log Out button ────────────────────
                    GestureDetector(
                      onTap: controller.logout,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child       : BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child : Container(
                            width : double.infinity,
                            height: 54,
                            decoration: BoxDecoration(
                              color       : Colors.red.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(100),
                              border      : Border.all(
                                color: Colors.red.withOpacity(0.4),
                                width: 1.5,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.logout_rounded,
                                  color: Colors.red.shade200,
                                  size : 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Log Out',
                                  style: TextStyle(
                                    fontSize  : 16,
                                    fontWeight: FontWeight.w600,
                                    color     : Colors.red.shade200,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                  ],
                ),
              ),
            );
          }),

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
          child: Icon(
            icon,
            color: Colors.white,
            size : 18,
          ),
        ),
      ),
    );
  }
}

// ── Glass text field ────────────────────────────────────
class _GlassField extends StatelessWidget {
  final String                label;
  final IconData              icon;
  final TextEditingController controller;
  final bool                  isEditing;

  const _GlassField({
    required this.label,
    required this.icon,
    required this.controller,
    required this.isEditing,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child       : BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child : Container(
          decoration: BoxDecoration(
            color       : isEditing
                ? Colors.white.withOpacity(0.2)
                : Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border      : Border.all(
              color: isEditing
                  ? Colors.white.withOpacity(0.6)
                  : Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: TextField(
            controller: controller,
            enabled   : isEditing,
            style     : TextStyle(
              color    : Colors.white,
              fontSize : 14,
              fontWeight: isEditing
                  ? FontWeight.w500
                  : FontWeight.w400,
            ),
            decoration: InputDecoration(
              labelText     : label,
              labelStyle    : TextStyle(
                color   : Colors.white.withOpacity(0.65),
                fontSize: 12,
              ),
              prefixIcon    : Icon(
                icon,
                color: Colors.white.withOpacity(0.7),
                size : 20,
              ),
              border        : InputBorder.none,
              enabledBorder : InputBorder.none,
              focusedBorder : InputBorder.none,
              disabledBorder: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                vertical  : 14,
                horizontal: 4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Glass menu row ──────────────────────────────────────
class _GlassMenuRow extends StatelessWidget {
  final IconData     icon;
  final String       title;
  final String       emoji;
  final VoidCallback onTap;

  const _GlassMenuRow({
    required this.icon,
    required this.title,
    required this.emoji,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical  : 16,
        ),
        child: Row(
          children: [

            // Emoji icon
            Text(emoji, style: const TextStyle(fontSize: 22)),

            const SizedBox(width: 14),

            // Title
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize  : 15,
                  fontWeight: FontWeight.w500,
                  color     : Colors.white,
                ),
              ),
            ),

            // Arrow
            Icon(
              Icons.arrow_forward_ios_rounded,
              size : 15,
              color: Colors.white.withOpacity(0.5),
            ),

          ],
        ),
      ),
    );
  }
}