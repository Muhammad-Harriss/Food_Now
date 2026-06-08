import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SplashController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 8));

    try {
      // ── Check if user session exists ─────────────────
      final session = Supabase.instance.client.auth.currentSession;

      if (session != null) {
        Get.offAllNamed('/home');
      } else {
        Get.offAllNamed('/login');
      }
    } catch (e) {
      // If anything fails, go to login
      Get.offAllNamed('/login');
    }
  }
}