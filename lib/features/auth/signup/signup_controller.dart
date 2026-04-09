import 'package:flutter/material.dart';
import '../../../app.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../routes/app_routes.dart';

class SignupController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final agreeToTerms = false.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleTerms() {
    agreeToTerms.value = !agreeToTerms.value;
  }

  void onSignUp() {
    if (!agreeToTerms.value) {
      rootScaffoldMessengerKey.currentState?.showSnackBar(
        SnackBar(
          content: const Text(
            'You must agree to the Terms and Conditions to create an account.',
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: Colors.white,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
        ),
      );
      return;
    }
    // Handle actual sign up logic
    AppPages.router.go(AppRoutes.home);
  }

  void onSignIn() {
    AppPages.router.go(AppRoutes.login); // Go back to login
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
