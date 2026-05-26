import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/services/auth_service.dart';
import '../../../routes/app_pages.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final loginFormKey = GlobalKey<FormState>();
  final signupFormKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final signupEmailController = TextEditingController();
  final signupPasswordController = TextEditingController();

  final isLoading = false.obs;

  // Clear fields helper
  void clearFields() {
    emailController.clear();
    passwordController.clear();
    signupEmailController.clear();
    signupPasswordController.clear();
  }

  Future<void> login() async {
    FocusScope.of(Get.context!).unfocus();
    if (!loginFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;
      await _authService.login(emailController.text.trim(), passwordController.text.trim());
      clearFields();
      Get.offAllNamed(Routes.HOME);
      Get.snackbar(
        "Success",
        "Welcome back!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withValues(alpha: 0.1),
        colorText: Colors.green[800],
      );
    } catch (e) {
      Get.snackbar(
        "Login Failed",
        e.toString(),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withValues(alpha: 0.1),
        colorText: Colors.red[800],
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signUp() async {
    FocusScope.of(Get.context!).unfocus();
    if (!signupFormKey.currentState!.validate()) return;

    try {
      isLoading.value = true;
      await _authService.signUp(signupEmailController.text.trim(), signupPasswordController.text.trim());
      clearFields();
      Get.offAllNamed(Routes.HOME);
      Get.snackbar(
        "Account Created",
        "Welcome to Elite Notes!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green.withValues(alpha: 0.1),
        colorText: Colors.green[800],
      );
    } catch (e) {
      Get.snackbar(
        "Signup Failed",
        e.toString(),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.withValues(alpha: 0.1),
        colorText: Colors.red[800],
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    clearFields();
    Get.offAllNamed(Routes.LOGIN);
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    signupEmailController.dispose();
    signupPasswordController.dispose();
    super.onClose();
  }
}
