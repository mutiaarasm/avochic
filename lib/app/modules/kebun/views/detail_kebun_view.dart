import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/kebun_model.dart';

class DetailKebunView extends StatelessWidget {
  const DetailKebunView({super.key});

  static const Color primaryGreen = Color(0xFF1B5E20);

  @override
  Widget build(BuildContext context) {
    final KebunModel kebun = Get.arguments as KebunModel;

    final bool adaTanaman = kebun.tanam.isNotEmpty;
    final tanam = adaTanaman ? kebun.tanam.first : null;

    final double? luasTanam = tanam?.luasTanam;
    final double? sisaLahan =
        adaTanaman ? kebun.luasKebun - luasTanam! : null;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: primaryGreen),
        title: Text(
          "Detail Kebun",
          style: GoogleFonts.inter(
            color: primaryGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _tile("Lokasi", kebun.lokasi),
            _tile("Luas Kebun", "${kebun.luasKebun} m²"),

            if (adaTanaman) ...[
              _tile("Luas Tertanam", "$luasTanam m²"),
              _tile("Sisa Lahan", "$sisaLahan m²"),
            ],

            _tile(
              "Catatan",
              (kebun.catatan == null || kebun.catatan!.isEmpty)
                  ? "-"
                  : kebun.catatan!,
            ),

            if (kebun.createdAt != null)
              _tile("Dibuat", kebun.createdAt!),

            const SizedBox(height: 20),

            /// ================= DATA TANAMAN =================
            if (!adaTanaman)
              _tile("Status Tanaman", "Belum ada tanaman"),

            if (adaTanaman) ...[
              _tile("Jenis Tanaman", tanam!.jenisTanaman),
              _tile(
                "Jumlah Tanaman",
                tanam.jumlahTanaman.toString(),
              ),
              _tile(
                "Tanggal Tanam",
                _formatDate(tanam.tanggalTanam),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    // Get.toNamed('/detail-tanam', arguments: tanam);
                  },
                  child: Text(
                    "Lihat Detail Tanaman",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _tile(String title, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: primaryGreen,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.year}";
  }
}
