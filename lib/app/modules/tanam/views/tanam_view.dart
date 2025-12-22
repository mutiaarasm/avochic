import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/tanam_controller.dart';

class TanamView extends GetView<TanamController> {
  const TanamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),

      appBar: AppBar(
        title: Text(
          "Tanaman",
          style: GoogleFonts.inter(
            color: const Color(0xFF1B5E20),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1B5E20),
        onPressed: () => Get.toNamed('/tanam-form'),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: Obx(() {
        if (controller.listTanam.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.eco_outlined,
                    size: 70, color: Colors.green.shade300),
                const SizedBox(height: 12),
                Text(
                  "Belum ada data tanam",
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Silakan tambahkan tanaman baru.",
                  style: GoogleFonts.inter(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: controller.listTanam.length,
          itemBuilder: (context, index) {
            final item = controller.listTanam[index];

            return GestureDetector(
              onTap: () {
                // nanti bisa diisi ke halaman detail tanam
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // ICON TANAMAN
                    Container(
                      height: 52,
                      width: 52,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.eco,
                          size: 28, color: Color(0xFF1B5E20)),
                    ),

                    const SizedBox(width: 16),

                    // TEXT INFO
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.nama,
                            style: GoogleFonts.inter(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Bibit: ${item.jumlah}",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              color: Colors.grey[700],
                            ),
                          ),
                          Text(
                            "Tanggal tanam: ${item.tanggal}",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 10),

                    // ICON NAVIGASI
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 28,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
