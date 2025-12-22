import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';

class OtpView extends StatelessWidget {
  OtpView({super.key});

  final authC = Get.find<AuthController>();

  // Controller untuk setiap digit OTP (6 digit)
  final List<TextEditingController> otpControllers =
      List.generate(6, (index) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    // Ambil email dari argument register
    final email = Get.arguments?['email'] ?? '';

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 60),
            Text(
              "Verifikasi OTP",
              style: GoogleFonts.inter(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Masukkan kode verifikasi yang dikirim ke email kamu ($email)",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),

            // Input OTP 6 digit
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 50,
                  child: TextField(
                    controller: otpControllers[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      counterText: "",
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Color(0xFF1B5E20),
                          width: 2,
                        ),
                      ),
                    ),
                    onChanged: (value) {
                      // otomatis pindah ke field berikutnya
                      if (value.isNotEmpty && index < 5) {
                        FocusScope.of(context).nextFocus();
                      }
                    },
                  ),
                );
              }),
            ),
            const SizedBox(height: 40),

            // Tombol verifikasi
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: authC.isLoading.value
                        ? null
                        : () {
                            final otp = otpControllers.map((c) => c.text).join();
                            if (otp.length < 6) {
                              Get.snackbar(
                                'Error',
                                'Kode OTP belum lengkap',
                                snackPosition: SnackPosition.BOTTOM,
                              );
                              return;
                            }
                            authC.verifyOtp(email, otp);
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B5E20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: authC.isLoading.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Verifikasi",
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                  ),
                )),
            const SizedBox(height: 20),

            // Tombol kirim ulang
            TextButton(
              onPressed: () async {
                if (email.isNotEmpty) {
                  await authC.register('Temp', email, '123456', '123456');
                } else {
                  Get.snackbar('Error', 'Email tidak ditemukan.');
                }
              },
              child: Text(
                "Kirim ulang kode",
                style: GoogleFonts.inter(
                  color: const Color(0xFF1B5E20),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
