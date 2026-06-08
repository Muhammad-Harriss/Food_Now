import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../../views/screens/profile_screen.dart';
import '../../views/screens/favourites_screen.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child : Stack(
        clipBehavior: Clip.none,
        children    : [

          // ── Glass nav background ────────────────────
          Positioned(
            bottom: 0,
            left  : 0,
            right : 0,
            child : ClipPath(
              clipper: _NavBarClipper(),
              child  : ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child : Container(
                    height    : 68,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF1565C0).withOpacity(0.85),
                          const Color(0xFF29ABE2).withOpacity(0.85),
                        ],
                      ),
                      border: Border(
                        top: BorderSide(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [

                        _NavItem(
                          icon      : Icons.home_rounded,
                          isSelected: currentIndex == 0,
                          onTap     : () => Get.offAllNamed('/home'),
                        ),

                        _NavItem(
                          icon      : currentIndex == 1
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          isSelected: currentIndex == 1,
                          onTap     : () => Get.to(
                            () => const FavouritesScreen(),
                            transition: Transition.rightToLeft,
                          ),
                        ),

                        const Expanded(child: SizedBox()),

                        _NavItem(
                          icon      : Icons.chat_bubble_outline_rounded,
                          isSelected: currentIndex == 3,
                          onTap     : () {},
                        ),

                        _NavItem(
                          icon      : Icons.person_outline_rounded,
                          isSelected: currentIndex == 4,
                          onTap     : () => Get.to(
                            () => const ProfileScreen(),
                            transition: Transition.rightToLeft,
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── FAB ────────────────────────────────────
          Positioned(
            top  : 0,
            left : 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width : 58,
                  height: 58,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF29ABE2),
                        Color(0xFF1565C0),
                      ],
                      begin: Alignment.topLeft,
                      end  : Alignment.bottomRight,
                    ),
                    shape    : BoxShape.circle,
                    border   : Border.all(
                      color: Colors.white,
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color     : const Color(0xFF29ABE2).withOpacity(0.5),
                        blurRadius: 14,
                        offset    : const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size : 28,
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}

class _NavBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const notchRadius = 36.0;
    final cx          = size.width * 0.5;
    final path        = Path();
    path.moveTo(0, 0);
    path.lineTo(cx - notchRadius - 20, 0);
    path.cubicTo(
      cx - notchRadius - 5, 0,
      cx - notchRadius,     notchRadius * 0.9,
      cx,                   notchRadius * 0.9,
    );
    path.cubicTo(
      cx + notchRadius,      notchRadius * 0.9,
      cx + notchRadius + 5,  0,
      cx + notchRadius + 20, 0,
    );
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(_NavBarClipper oldClipper) => false;
}

class _NavItem extends StatelessWidget {
  final IconData     icon;
  final bool         isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap    : onTap,
        behavior : HitTestBehavior.opaque,
        child    : Center(
          child: Icon(
            icon,
            size : 26,
            color: isSelected
                ? Colors.white
                : Colors.white.withOpacity(0.55),
          ),
        ),
      ),
    );
  }
}