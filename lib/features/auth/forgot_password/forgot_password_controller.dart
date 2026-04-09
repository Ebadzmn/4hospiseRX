import 'package:flutter/material.dart';
import '../../../app.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../routes/app_routes.dart';

class ForgotPasswordController extends GetxController {
  final emailController = TextEditingController();

  void onSendResetLink() {
    rootScaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: const Text(
          'If an account exists for this email, you will receive a reset link.',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      AppPages.router.go(AppRoutes.login);
    });
  }

  void onBackToSignIn() {
    AppPages.router.go(AppRoutes.login);
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
