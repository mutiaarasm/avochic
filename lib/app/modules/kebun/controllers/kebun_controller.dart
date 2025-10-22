import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class KebunController extends GetxController {
  // Reactive list berisi semua kebun
  var kebunList = <Map<String, dynamic>>[].obs;

  // Controller textfield
  final namaController = TextEditingController();
  final lokasiController = TextEditingController();
  final tanamanController = TextEditingController();
  final jumlahPohonController = TextEditingController();
  final luasController = TextEditingController();
  final tanggalTanamController = TextEditingController();
  final catatanController = TextEditingController();

  // ----------------------------
  // Fungsi utama untuk show popup
  // ----------------------------
  void showPilihanKebunDialog(BuildContext context) {
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Wrap(
        children: [
          Center(
            child: Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              "Status Kebun",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              "Apakah kebunnya sudah ditanam atau belum?",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Tombol pilihan
          ElevatedButton(
            onPressed: () {
              Get.back();
              showFormKebun(context, sudahDitanam: true);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1B5E20),
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              "Sudah Ditanam",
              style: GoogleFonts.inter(
                fontSize: 15,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () {
              Get.back();
              showFormKebun(context, sudahDitanam: false);
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF1B5E20), width: 1.6),
              minimumSize: const Size(double.infinity, 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              "Belum Ditanam",
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1B5E20),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              "Batal",
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}


  // --------------------------------
  // Form tambah kebun (2 versi beda)
  // --------------------------------
  void showFormKebun(BuildContext context, {required bool sudahDitanam}) {
  // Reset form
  namaController.clear();
  lokasiController.clear();
  tanamanController.clear();
  jumlahPohonController.clear();
  luasController.clear();
  tanggalTanamController.clear();
  catatanController.clear();

  Get.bottomSheet(
    Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sudahDitanam
                  ? "Tambah Kebun (Sudah Ditanam)"
                  : "Tambah Kebun (Belum Ditanam)",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 16),

            _buildTextField("Nama Kebun", namaController),
            _buildTextField("Lokasi", lokasiController),
            _buildTextField("Luas (m²)", luasController,
                keyboard: TextInputType.number),

            if (sudahDitanam) ...[
              _buildTextField("Jenis Tanaman", tanamanController),
              _buildTextField("Jumlah Pohon", jumlahPohonController,
                  keyboard: TextInputType.number),
              _buildTextField("Tanggal Tanam (dd/mm/yyyy)",
                  tanggalTanamController),
            ],

            _buildTextField("Catatan (opsional)", catatanController,
                maxLines: 2),
            const SizedBox(height: 20),

            // 🔽 Tombol simpan di tengah
            Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    tambahKebun(sudahDitanam);
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B5E20),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Simpan",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}


  // ----------------------------
  // Tambah kebun baru ke list
  // ----------------------------
  void tambahKebun(bool sudahDitanam) {
    final kebun = {
      "nama": namaController.text,
      "lokasi": lokasiController.text,
      "luas": luasController.text,
      "tanaman": sudahDitanam ? tanamanController.text : "-",
      "jumlahPohon": sudahDitanam ? int.tryParse(jumlahPohonController.text) ?? 0 : 0,
      "tanggalTanam": sudahDitanam ? tanggalTanamController.text : "-",
      "catatan": catatanController.text,
    };

    kebunList.add(kebun);
    update();
  }

  // ----------------------------
  // Edit kebun
  // ----------------------------
  void editKebun(BuildContext context, int index) {
  final kebun = kebunList[index];

  namaController.text = kebun["nama"];
  lokasiController.text = kebun["lokasi"];
  tanamanController.text = kebun["tanaman"];
  jumlahPohonController.text = kebun["jumlahPohon"].toString();
  luasController.text = kebun["luas"].toString();
  tanggalTanamController.text = kebun["tanggalTanam"];
  catatanController.text = kebun["catatan"];

  Get.bottomSheet(
    Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Edit Kebun",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 16),

            _buildTextField("Nama Kebun", namaController),
            _buildTextField("Lokasi", lokasiController),
            _buildTextField("Luas (m²)", luasController,
                keyboard: TextInputType.number),
            _buildTextField("Jenis Tanaman", tanamanController),
            _buildTextField("Jumlah Pohon", jumlahPohonController,
                keyboard: TextInputType.number),
            _buildTextField("Tanggal Tanam", tanggalTanamController),
            _buildTextField("Catatan", catatanController, maxLines: 2),
            const SizedBox(height: 20),

            Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    kebunList[index] = {
                      "nama": namaController.text,
                      "lokasi": lokasiController.text,
                      "luas": luasController.text,
                      "tanaman": tanamanController.text,
                      "jumlahPohon":
                          int.tryParse(jumlahPohonController.text) ?? 0,
                      "tanggalTanam": tanggalTanamController.text,
                      "catatan": catatanController.text,
                    };
                    kebunList.refresh();
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B5E20),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Simpan",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

  // Hapus kebun
  // ----------------------------
  void hapusKebun(int index) {
    Get.dialog(
      AlertDialog(
        title: const Text("Hapus Kebun"),
        content: const Text("Apakah Anda yakin ingin menghapus kebun ini?"),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              kebunList.removeAt(index);
              Get.back();
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // ----------------------------
  // Widget Helper untuk TextField
  // ----------------------------
  Widget _buildTextField(String label, TextEditingController controller,
      {TextInputType keyboard = TextInputType.text, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: GoogleFonts.inter(color: Colors.grey[700]),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF1B5E20)),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF1B5E20), width: 2),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
