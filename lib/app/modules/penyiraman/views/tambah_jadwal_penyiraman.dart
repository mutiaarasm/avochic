import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/penyiraman_controller.dart';

class TambahJadwalPenyiramanView extends GetView<PenyiramanController> {
  const TambahJadwalPenyiramanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Jadwal Penyiraman"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Dropdown Kebun
            Text(
              "Pilih Kebun",
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Obx(() => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: DropdownButton<String>(
                    value: controller.kebunDipilih.value.isEmpty
                        ? null
                        : controller.kebunDipilih.value,
                    hint: const Text("Pilih Kebun"),
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: controller.kebunController.kebunList
                        .map((k) => DropdownMenuItem<String>(
                              value: k.lokasi, // ✅ pakai lokasi
                              child: Text(k.lokasi),
                            ))
                        .toList(),
                    onChanged: (val) =>
                        controller.kebunDipilih.value = val ?? "",
                  ),
                )),
            const SizedBox(height: 20),

            /// Dropdown Frekuensi
            Text(
              "Frekuensi Penyiraman",
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Obx(() => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12),
                  ),
                  child: DropdownButton<String>(
                    value: controller.frekuensiDipilih.value,
                    isExpanded: true,
                    underline: const SizedBox(),
                    items: controller.listFrekuensi
                        .map((f) => DropdownMenuItem(
                              value: f,
                              child: Text(f),
                            ))
                        .toList(),
                    onChanged: (val) => controller.frekuensiDipilih.value =
                        val ?? controller.listFrekuensi.first,
                  ),
                )),
            const SizedBox(height: 20),

            /// Time Picker
            Text(
              "Jam Penyiraman",
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Obx(() => InkWell(
                  onTap: () async {
                    TimeOfDay? picked = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );
                    if (picked != null) {
                      controller.jamDipilih.value =
                          "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}";
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Text(
                      controller.jamDipilih.value.isEmpty
                          ? "Pilih Jam"
                          : controller.jamDipilih.value,
                      style: GoogleFonts.inter(fontSize: 14),
                    ),
                  ),
                )),
            const SizedBox(height: 20),

            /// Catatan
            Text(
              "Catatan (Opsional)",
              style: GoogleFonts.inter(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            TextField(
              onChanged: (val) => controller.catatanC.value = val,
              maxLines: 3,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[200],
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 30),

            /// Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: controller.tambahJadwal,
                child: Text(
                  "Simpan Jadwal",
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
