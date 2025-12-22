import 'package:app_avocado/app/modules/penyiraman/views/tambah_jadwal_penyiraman.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/penyiraman_controller.dart';

class PenyiramanView extends GetView<PenyiramanController> {
  const PenyiramanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jadwal Penyiraman"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.penyiramanList.isEmpty) {
          return const Center(
            child: Text("Belum ada jadwal penyiraman"),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.penyiramanList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = controller.penyiramanList[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                title: Text(
                  item.kebun,
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Text(
                  "${item.frekuensi} • ${item.jam}",
                  style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[700]),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => controller.hapusJadwal(item.id),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF1B5E20),
        child: const Icon(Icons.add),
        onPressed: () => Get.to(() => const TambahJadwalPenyiramanView()),
      ),
    );
  }
}
