import 'package:flutter/material.dart';
import '../../app.dart';
import 'package:get/get.dart';
import '../../routes/app_pages.dart';
import '../../routes/app_routes.dart';

class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;
  final isLicensed = false.obs;

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void toggleLicensed() {
    isLicensed.value = !isLicensed.value;
  }

  void onSkip() {
    AppPages.router.go(AppRoutes.login);
  }

  void onContinue() {
    if (currentPage.value == 0) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      if (isLicensed.value) {
        AppPages.router.go(AppRoutes.signup);
      } else {
        rootScaffoldMessengerKey.currentState?.showSnackBar(
          SnackBar(
            content: const Text(
              'Please agree to the clinical disclaimer to continue.',
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
            backgroundColor: Colors.white.withValues(alpha: 0.9),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
          ),
        );
      }
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
