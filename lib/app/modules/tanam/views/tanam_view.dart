import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/tanam_controller.dart';

class TanamView extends GetView<TanamController> {
  const TanamView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Manajemen Tanam",
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: const Color(0xFF1B5E20),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF1B5E20)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              "Catat Aktivitas Penanaman",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Luas Kebun
            TextField(
              controller: controller.luasKebunController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Luas Kebun (m²)",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Tanggal Tanam
            TextField(
              controller: controller.tanggalTanamController,
              readOnly: true,
              onTap: () => controller.pilihTanggalTanam(context),
              decoration: InputDecoration(
                labelText: "Tanggal Tanam",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                suffixIcon: const Icon(Icons.calendar_today_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Jenis Benih
            TextField(
              controller: controller.jenisBenihController,
              decoration: InputDecoration(
                labelText: "Jenis Benih",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                hintText: "Misal: Mentega, Aligator, Miki",
                hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Jumlah Bibit
            TextField(
              controller: controller.jumlahBibitController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Jumlah Bibit",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Jumlah Pohon
            TextField(
              controller: controller.jumlahPohonController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Jumlah Pohon",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Pola Tanam
            TextField(
              controller: controller.polaTanamController,
              decoration: InputDecoration(
                labelText: "Pola Tanam",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                hintText: "Misal: Baris sejajar, zig-zag, melingkar",
                hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // FORM FIELD: Catatan
            TextField(
              controller: controller.catatanController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Catatan Tambahan",
                labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
                alignLabelWithHint: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // TOMBOL SIMPAN
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: controller.simpanDataTanam,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.save, color: Colors.white),
                label: Text(
                  "Simpan Data",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),

            // DAFTAR DATA
            Text(
              "Data Penanaman Terbaru",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 12),

            Obx(() {
              if (controller.listTanam.isEmpty) {
                return Center(
                  child: Text(
                    "Belum ada data penanaman",
                    style: GoogleFonts.inter(color: Colors.grey[600]),
                  ),
                );
              }
              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.listTanam.length,
                itemBuilder: (context, index) {
                  final data = controller.listTanam[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.eco, color: Color(0xFF1B5E20)),
                      ),
                      title: Text(
                        "Benih: ${data["jenisBenih"]}",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                      subtitle: Text(
                        "Tanggal: ${data["tanggal"]}\n"
                        "Luas: ${data["luas"]} m²\n"
                        "Jumlah Bibit: ${data["jumlahBibit"]}\n"
                        "Jumlah Pohon: ${data["jumlahPohon"]}\n"
                        "Pola: ${data["polaTanam"]}\n"
                        "Catatan: ${data["catatan"]}",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
