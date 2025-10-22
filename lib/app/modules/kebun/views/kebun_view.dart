import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/kebun_controller.dart';

class KebunView extends GetView<KebunController> {
  const KebunView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Manajemen Kebun",
          style: GoogleFonts.inter(
            color: const Color(0xFF1B5E20),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx(() {
        if (controller.kebunList.isEmpty) {
          return _buildEmptyState(context);
        } else {
          return _buildKebunList();
        }
      }),

      floatingActionButton: Obx(() {
        return controller.kebunList.isNotEmpty
            ? FloatingActionButton.extended(
                backgroundColor: const Color(0xFF1B5E20),
                icon: const Icon(Icons.add, color: Colors.white),
                label: Text(
                  "Tambah Kebun",
                  style: GoogleFonts.inter(color: Colors.white),
                ),
                onPressed: () => controller.showPilihanKebunDialog(context),
              )
            : const SizedBox.shrink();
      }),
    );
  }

  // 🪴 Saat belum ada kebun
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/kebun.png", height: 180),
            const SizedBox(height: 20),
            Text(
              "Belum ada kebun terdaftar",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Tambahkan kebun Anda untuk mulai memantau tanaman dan aktivitasnya.",
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () => controller.showPilihanKebunDialog(context),
              icon: const Icon(Icons.add, color: Colors.white),
              label: Text(
                "Tambah Kebun",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B5E20),
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🌿 Daftar kebun yang sudah ditambahkan
  Widget _buildKebunList() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: controller.kebunList.length,
      itemBuilder: (context, index) {
        final kebun = controller.kebunList[index];
        return _buildKebunCard(context, kebun, index);
      },
    );
  }

  // 🌾 Desain tiap kebun
  Widget _buildKebunCard(
      BuildContext context, Map<String, dynamic> kebun, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 3,
      shadowColor: Colors.green.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Colors.green[50],
                  backgroundImage: const AssetImage("assets/images/avocado2.png"),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kebun["nama"] ?? "-",
                        style: GoogleFonts.inter(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1B5E20),
                        ),
                      ),
                      Text(
                        kebun["lokasi"] ?? "Lokasi tidak diketahui",
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Color(0xFF1B5E20)),
                  onPressed: () => controller.editKebun(context, index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => controller.hapusKebun(index),
                ),
              ],
            ),
            const Divider(height: 24, color: Color(0xFF1B5E20)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _infoTile("🌾 Tanaman", kebun["tanaman"] ?? "-"),
                _infoTile("🌱 Pohon", "${kebun["jumlahPohon"] ?? 0}"),
                _infoTile("📏 Luas", "${kebun["luas"] ?? 0} m²"),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "📅 Tanggal Tanam: ${kebun["tanggalTanam"] ?? '-'}",
              style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[700]),
            ),
            if (kebun["catatan"] != null && kebun["catatan"].isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "📝 Catatan: ${kebun["catatan"]}",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // 🔎 Widget kecil untuk info
  Widget _infoTile(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1B5E20),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
