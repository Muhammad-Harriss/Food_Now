import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:food_now/controller/splash_controller.dart';
import 'package:food_now/core/constants/app_colors.dart';
import 'package:food_now/core/constants/app_image.dart';
import 'package:food_now/core/constants/app_text_style.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Ensure controller is initialized
    Get.put(SplashController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBg,
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(255, 83, 191, 236),
                  Color.fromARGB(255, 83, 191, 236),
                  Color.fromARGB(255, 216, 230, 235),
                ],
              ),
            ),
          ),

          // Logo
          Positioned(
            top: MediaQuery.of(context).size.height * 0.30,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'FoodNow',
                style: AppTextStyles.splashLogo,
              ),
            ),
          ),

          // Left Burger
          Positioned(
            bottom: -95,
            left: -85,
            child: Image.asset(
              AppImages.splashBurger2,
              width: 365,
              fit: BoxFit.contain,
            ),
          ),

          // Right Burger
          Positioned(
            bottom: -35,
            right: -98,
            child: Image.asset(
              AppImages.splashBurger1,
              width: 395,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}