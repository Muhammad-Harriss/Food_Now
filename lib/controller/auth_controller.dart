import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/supabase_service.dart';

class AuthController extends GetxController {

  // ── Loading state ─────────────────────────────────────
  final RxBool isLoading = false.obs;

  // ── Login text controllers ────────────────────────────
  final loginEmailCtrl    = TextEditingController();
  final loginPasswordCtrl = TextEditingController();

  // ── Signup text controllers ───────────────────────────
  final signupNameCtrl     = TextEditingController();
  final signupEmailCtrl    = TextEditingController();
  final signupAddressCtrl  = TextEditingController();
  final signupPasswordCtrl = TextEditingController();

  // ── Password visibility ───────────────────────────────
  final RxBool showLoginPassword  = false.obs;
  final RxBool showSignupPassword = false.obs;

  // ── LOGIN ─────────────────────────────────────────────
  Future<void> login() async {
    final email    = loginEmailCtrl.text.trim();
    final password = loginPasswordCtrl.text.trim();

    // ── Validation ────────────────────────────────────
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      await SupabaseService.instance.signIn(
        email   : email,
        password: password,
      );
      Get.offAllNamed('/home');

    } on AuthException catch (e) {
      // ── Handle specific login errors ─────────────────
      String message = 'Login failed. Please try again.';

      if (e.message.contains('Invalid login credentials') ||
          e.message.contains('invalid_credentials')) {
        message = 'Wrong email or password. Please try again.';
      } else if (e.message.contains('Email not confirmed')) {
        message = 'Please verify your email before logging in.';
      } else if (e.message.contains('rate_limit')) {
        message = 'Too many attempts. Please wait and try again.';
      } else {
        message = e.message;
      }

      Get.snackbar(
        'Login Failed',
        message,
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
        duration       : const Duration(seconds: 4),
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ── SIGNUP ────────────────────────────────────────────
  Future<void> signup() async {
    final name     = signupNameCtrl.text.trim();
    final email    = signupEmailCtrl.text.trim();
    final address  = signupAddressCtrl.text.trim();
    final password = signupPasswordCtrl.text.trim();

    // ── Validation ────────────────────────────────────
    if (name.isEmpty || email.isEmpty ||
        address.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all fields',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
      );
      return;
    }

    if (password.length < 6) {
      Get.snackbar(
        'Error',
        'Password must be at least 6 characters',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
      );
      return;
    }

    if (!GetUtils.isEmail(email)) {
      Get.snackbar(
        'Error',
        'Please enter a valid email address',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      await SupabaseService.instance.signUp(
        email   : email,
        password: password,
        name    : name,
        address : address,
      );
      Get.offAllNamed('/home');

    } on AuthException catch (e) {
      // ── Handle specific signup errors ─────────────────
      String message = 'Signup failed. Please try again.';

      if (e.message.contains('over_email_send_rate_limit') ||
          e.message.contains('rate_limit')) {
        message = 'Too many attempts. Please wait 60 seconds and try again.';
      } else if (e.message.contains('already registered') ||
                 e.message.contains('User already registered')) {
        message = 'This email is already registered. Please login instead.';
      } else if (e.message.contains('invalid') ||
                 e.message.contains('Invalid')) {
        message = 'Invalid email address. Please check and try again.';
      } else if (e.message.contains('weak_password') ||
                 e.message.contains('Password should be')) {
        message = 'Password is too weak. Use at least 6 characters.';
      } else {
        message = e.message;
      }

      Get.snackbar(
        'Signup Failed',
        message,
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
        duration       : const Duration(seconds: 5),
        margin         : const EdgeInsets.all(16),
        borderRadius   : 12,
      );

    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong. Please try again.',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFF4D4D),
        colorText      : Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ── Dispose ───────────────────────────────────────────
  @override
  void onClose() {
    loginEmailCtrl.dispose();
    loginPasswordCtrl.dispose();
    signupNameCtrl.dispose();
    signupEmailCtrl.dispose();
    signupAddressCtrl.dispose();
    signupPasswordCtrl.dispose();
    super.onClose();
  }
}