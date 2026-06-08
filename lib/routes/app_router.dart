import 'package:food_now/controller/combo_detail_controller.dart';
import 'package:food_now/controller/confirmation_controller.dart';
import 'package:food_now/controller/home_controller.dart';
import 'package:food_now/controller/item_detail_controller.dart';
import 'package:food_now/controller/payment_controller.dart';
import 'package:food_now/controller/profile_controller.dart';
import 'package:food_now/controller/splash_controller.dart';
import 'package:get/get.dart';
import '../views/screens/splash_screen.dart';
import '../views/screens/home_screen.dart';
import '../views/screens/item_detail_screen.dart';
import '../views/screens/combo_detail_screen.dart';
import '../views/screens/payment_screen.dart';
import '../views/screens/confirmation_screen.dart';
import '../views/screens/profile_screen.dart';
import 'app_routes.dart';

class AppRouter {
  AppRouter._();

  static final List<GetPage> pages = [

    // ── Splash ───────────────────────────────────────────
    GetPage(
      name       : AppRoutes.splash,
      page       : () => const SplashScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => SplashController());
      }),
      transition : Transition.fadeIn,
    ),

    // ── Home ─────────────────────────────────────────────
    GetPage(
      name       : AppRoutes.home,
      page       : () => const HomeScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => HomeController());
      }),
      transition : Transition.fadeIn,
    ),

    // ── Item Detail ──────────────────────────────────────
    GetPage(
      name       : AppRoutes.itemDetail,
      page       : () => const ItemDetailScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => ItemDetailController());
      }),
      transition : Transition.rightToLeft,
    ),

    // ── Combo Detail ─────────────────────────────────────
    GetPage(
      name       : AppRoutes.comboDetail,
      page       : () => const ComboDetailScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => ComboDetailController());
      }),
      transition : Transition.rightToLeft,
    ),

    // ── Payment ──────────────────────────────────────────
    GetPage(
      name       : AppRoutes.payment,
      page       : () => const PaymentScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => PaymentController());
      }),
      transition : Transition.rightToLeft,
    ),

    // ── Confirmation ─────────────────────────────────────
    GetPage(
      name       : AppRoutes.confirmation,
      page       : () => const ConfirmationScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => ConfirmationController());
      }),
      transition : Transition.fadeIn,
    ),

    // ── Profile ──────────────────────────────────────────
    GetPage(
      name       : AppRoutes.profile,
      page       : () => const ProfileScreen(),
      binding    : BindingsBuilder(() {
        Get.lazyPut(() => ProfileController());
      }),
      transition : Transition.rightToLeft,
    ),

  ];
}