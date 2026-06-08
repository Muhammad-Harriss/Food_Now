import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/supabase_service.dart';

class ProfileController extends GetxController {

  // ── Rename to avoid Dart conflicts ────────────────────
  final RxString userName    = ''.obs;   // ← was 'name'
  final RxString userEmail   = ''.obs;   // ← was 'email'
  final RxString userAddress = ''.obs;   // ← was 'address'
  final RxBool   isLoading   = false.obs;
  final RxBool   isEditing   = false.obs;
  final RxBool   isSaving    = false.obs;

  // ── Text controllers ──────────────────────────────────
  final nameCtrl    = TextEditingController();
  final emailCtrl   = TextEditingController();
  final addressCtrl = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  // ── Load profile from Supabase ────────────────────────
  Future<void> loadProfile() async {
    isLoading.value = true;
    try {
      final profile = await SupabaseService.instance.getProfile();
      if (profile != null) {
        userName.value    = profile['name']    ?? '';
        userEmail.value   = profile['email']   ?? '';
        userAddress.value = profile['address'] ?? '';

        nameCtrl.text    = userName.value;
        emailCtrl.text   = userEmail.value;
        addressCtrl.text = userAddress.value;
      }
    } catch (e) {
      Get.snackbar(
        'Error', 'Failed to load profile',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ── Toggle edit mode ──────────────────────────────────
  void toggleEditMode() {
    isEditing.value = !isEditing.value;
  }

  // ── Save profile ──────────────────────────────────────
  Future<void> saveProfile() async {
    isSaving.value = true;
    try {
      await SupabaseService.instance.updateProfile(
        name   : nameCtrl.text.trim(),
        address: addressCtrl.text.trim(),
      );
      userName.value    = nameCtrl.text.trim();
      userAddress.value = addressCtrl.text.trim();
      isEditing.value   = false;

      Get.snackbar(
        'Success', 'Profile updated!',
        snackPosition  : SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF29ABE2),
        colorText      : const Color(0xFFFFFFFF),
      );
    } catch (e) {
      Get.snackbar(
        'Error', 'Failed to update profile',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isSaving.value = false;
    }
  }

  // ── Logout ────────────────────────────────────────────
  Future<void> logout() async {
    await SupabaseService.instance.signOut();
    Get.offAllNamed('/login');
  }

  @override
  void onClose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    addressCtrl.dispose();
    super.onClose();
  }
}