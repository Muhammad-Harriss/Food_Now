import 'package:get/get.dart';

class ConfirmationController extends GetxController {

  // ── Go back to Home clearing all routes ───────────────
  void onGoBack() {
    Get.offAllNamed('/home');
  }
}