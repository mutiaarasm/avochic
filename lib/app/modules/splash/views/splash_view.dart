import 'package:app_avocado/app/modules/splash/controllers/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF388E3C), 
      body: Center(
        child: Obx(
          () => AnimatedOpacity(
            opacity: controller.isVisible.value ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 800),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                AnimatedScale(
                  scale: controller.isVisible.value ? 1.0 : 0.8,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeOutBack,
                  child: Image.asset(
                    "assets/avo_logo.png",
                    height: 180,
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  "AvoChic",
                  style: GoogleFonts.raleway(
                    textStyle: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
