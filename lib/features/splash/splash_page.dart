import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'splash_controller.dart';
import '../../core/widgets/loader.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

    // Exact colors referenced from the logo image
    final Color blueColor = const Color(0xFF33B5E5);
    final Color bottomTextColor = const Color(0xFFAFD1E0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // The splash logo image
                    Image.asset(
                      'assets/images/logo.png',
                      width: 280,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildFallbackLogo(blueColor);
                      },
                    ),
                    const SizedBox(height: 24),
                    // Three animated dots loader mimicking the image
                    ThreeDotsLoader(color: blueColor, size: 12),
                  ],
                ),
              ),
            ),
            // Bottom text as seen in the splash image
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Text(
                'Empowering Compassionate Care',
                style: TextStyle(
                  color: bottomTextColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fallback UI to roughly mirror the logo if the image asset isn't added yet
  Widget _buildFallbackLogo(Color blueColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Custom 4 graphic approximation
        Container(
          width: 50,
          height: 60,
          alignment: Alignment.center,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const Text(
                '4',
                style: TextStyle(
                  fontSize: 65,
                  fontWeight: FontWeight.w300,
                  color: Color(0xFF1E3A5F),
                  height: 1.0,
                ),
              ),
              Positioned(
                right: -10,
                bottom: -5,
                child: Icon(Icons.add_box, color: blueColor, size: 32),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w600,
              fontFamily: 'Helvetica',
            ),
            children: [
              const TextSpan(
                text: 'hospice',
                style: TextStyle(color: Color(0xFF1E3A5F)),
              ),
              TextSpan(
                text: 'RX',
                style: TextStyle(color: blueColor),
              ),
              TextSpan(
                text: '™',
                style: TextStyle(
                  color: blueColor,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
