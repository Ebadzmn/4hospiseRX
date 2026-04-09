import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import 'onboarding_controller.dart';
import '../../routes/app_pages.dart';
import '../../routes/app_routes.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            stops: [0.0849, 0.50, 0.9151],
            colors: [Color(0xFF0A2A6E), Color(0xFF1952A8), Color(0xFF38B6FF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header: Skip button
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0, top: 8.0),
                  child: Obx(() {
                    return Opacity(
                      opacity: controller.currentPage.value == 0 ? 1.0 : 0.0,
                      child: TextButton(
                        onPressed: controller.currentPage.value == 0
                            ? controller.onSkip
                            : null,
                        child: Text(
                          'Skip',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 16,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Main Pages Container
              Expanded(
                child: PageView(
                  controller: controller.pageController,
                  onPageChanged: controller.onPageChanged,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildPageOne(controller),
                    _buildPageTwo(controller),
                  ],
                ),
              ),

              // Bottom Area (Indicators & Button)
              Obx(() => _buildBottomBar(controller)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageOne(OnboardingController controller) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            // Grid of Glassmorphism Icons
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildGlassIcon(Icons.calculate_outlined),
                    const SizedBox(width: 12),
                    _buildGlassIcon(Icons.psychology_outlined),
                    const SizedBox(width: 12),
                    _buildGlassIcon(Icons.bolt_outlined),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildGlassIcon(Icons.air_outlined),
                    const SizedBox(width: 12),
                    _buildGlassIcon(Icons.water_drop_outlined),
                    const SizedBox(width: 12),
                    _buildGlassIcon(Icons.bar_chart_outlined),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),

            // "12 CLINICAL TOOLS" Pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
              ),
              child: const Text(
                '12 CLINICAL TOOLS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Title
            const Text(
              'Everything\nYou Need at\nthe Bedside',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                height: 1.15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),

            // Subtitle
            Text(
              'Methadone calculator, PPS assessment,\nseizure protocols, delirium management,\nand more — all alphabetized and\nsearchable.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 15,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageTwo(OnboardingController controller) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Floating book icon stack
            SizedBox(
              width: 140,
              height: 140,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // Main glassmorphic box
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.4),
                        width: 1.5,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
                        child: const Center(
                          child: Icon(
                            Icons.menu_book_outlined,
                            color: Colors.white,
                            size: 54,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Green check overlay top right
                  Positioned(
                    top: 2,
                    right: 2,
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: const Color(0xFF00C853),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.check, color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                  // Blue bolt overlay bottom left
                  Positioned(
                    bottom: 2,
                    left: 2,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF29B6F6),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.bolt, color: Colors.white, size: 24),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // "EVIDENCE-BASED" Pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withValues(alpha: 0.4)),
              ),
              child: const Text(
                'EVIDENCE-BASED',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Title
            const Text(
              'Trusted Clinical\nGuidance',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                height: 1.15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),

            // Subtitle
            Text(
              'Built by hospice pharmacists. Every\nprotocol, calculator, and decision tree\nbacked by current clinical evidence.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),

            // Disclaimer Box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.white.withValues(alpha: 0.9),
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  height: 1.4,
                                ),
                                children: [
                                  const TextSpan(
                                    text: 'Clinical Disclaimer: ',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        'This app is intended for licensed healthcare professionals. All calculations are for reference only and do not replace clinical judgment. Always verify doses with current references and institutional protocols.',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.85,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: controller.toggleLicensed,
                        borderRadius: BorderRadius.circular(8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Obx(() {
                              return Icon(
                                controller.isLicensed.value
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                color: controller.isLicensed.value
                                    ? Colors.white
                                    : Colors.white.withValues(alpha: 0.6),
                                size: 24,
                              );
                            }),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text(
                                'I am a licensed healthcare professional and agree to these terms',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(OnboardingController controller) {
    bool isPage1 = controller.currentPage.value == 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 2 Page Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDot(isPage1),
              const SizedBox(width: 8),
              _buildDot(!isPage1),
            ],
          ),
          const SizedBox(height: 24),

          // Main Action Button
          InkWell(
            onTap: controller.onContinue,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isPage1 ? 'Continue' : 'Get Started',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Login Subtext (only show gracefully on page 2)
          AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: isPage1 ? 0.0 : 1.0,
            child: isPage1
                ? const SizedBox(height: 20) // occupy space
                : GestureDetector(
                    onTap: () => AppPages.router.go(AppRoutes.login),
                    child: Text(
                      'Already have an account? Sign In',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassIcon(IconData icon) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: Center(child: Icon(icon, color: Colors.white, size: 28)),
        ),
      ),
    );
  }

  Widget _buildDot(bool active) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: active ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
