import 'package:app_avocado/app/modules/auth/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});
  final authC = Get.put(AuthController()); // controller GetX

  // controller untuk textfield
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final confirmC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Gambar header atas
          SizedBox(
            height: 280,
            width: double.infinity,
            child: Image.asset(
              "assets/plant.jpg",
              fit: BoxFit.cover,
            ),
          ),

          // Bagian putih (form)
          DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.65,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Handle kecil
                      Container(
                        width: 40,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 18),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      // Judul
                      Text(
                        "Daftar",
                        style: GoogleFonts.inter(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFF1B5E20),
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 8),

                      Text(
                        "Gabung bersama AvoChic sekarang",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Input Nama
                      _buildInputField(
                        hint: "Nama Lengkap",
                        icon: Icons.person_outline,
                        controller: nameC,
                      ),
                      const SizedBox(height: 16),

                      // Input Email
                      _buildInputField(
                        hint: "Alamat Email",
                        icon: Icons.email_outlined,
                        controller: emailC,
                      ),
                      const SizedBox(height: 16),

                      // Input Password
                      _buildInputField(
                        hint: "Kata Sandi",
                        icon: Icons.lock_outline,
                        obscure: true,
                        controller: passC,
                      ),
                      const SizedBox(height: 16),

                      // Input Konfirmasi Password
                      _buildInputField(
                        hint: "Konfirmasi Kata Sandi",
                        icon: Icons.lock_reset_outlined,
                        obscure: true,
                        controller: confirmC,
                      ),
                      const SizedBox(height: 24),


                      // Tombol daftar
                      Obx(() => Container(
                        width: double.infinity,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1B5E20).withOpacity(0.18),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: authC.isLoading.value
                              ? null
                              : () {
                                  if (passC.text != confirmC.text) {
                                    Get.snackbar('Error', 'Konfirmasi password tidak sama');
                                  } else {
                                    authC.register(nameC.text, emailC.text, passC.text,confirmC.text);
                                  }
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
                                  "Daftar",
                                  style: GoogleFonts.inter(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      )),

                      const SizedBox(height: 22),

                      // Sudah punya akun
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Sudah punya akun? ",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.toNamed('/login'); // balik ke login
                            },
                            child: Text(
                              "Masuk",
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: const Color(0xFF1B5E20),
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // Reusable input
  Widget _buildInputField({
    required String hint,
    required IconData icon,
    bool obscure = false,
    TextEditingController? controller,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: Colors.grey[50],
        border: Border.all(
          color: Colors.grey[300]!,
          width: 1.5,
        ),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(color: Colors.grey[600]),
          border: InputBorder.none,
          prefixIcon: Icon(icon, color: Colors.grey[500]),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }
}
