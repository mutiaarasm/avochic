import 'package:app_avocado/app/modules/tanam/models/tanam_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/kebun_controller.dart';
import '../models/kebun_model.dart';

class KebunView extends GetView<KebunController> {
  const KebunView({super.key});

  static const Color primaryGreen = Color(0xFF1B5E20);

  @override
  Widget build(BuildContext context) {
    // Pastikan controller sudah di-inject via Get.put(KebunController())
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Manajemen Kebun",
          style: GoogleFonts.inter(
            color: primaryGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /// ================= BODY =================
      body: Obx(() {
        if (controller.isLoading.value && controller.kebunList.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: primaryGreen),
          );
        }

        return RefreshIndicator(
          color: primaryGreen,
          onRefresh: controller.fetchKebun,
          child: controller.kebunList.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 120),
                    Center(
                      child: Text(
                        "Belum ada kebun",
                        style: GoogleFonts.inter(color: Colors.grey),
                      ),
                    ),
                  ],
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: controller.kebunList.length,
                  itemBuilder: (_, i) {
                    final KebunModel kebun = controller.kebunList[i];

                    final List<TanamModel> tanamList = kebun.tanam;
                    final bool sudahTanam = tanamList.isNotEmpty;

                    final double luasTanam =
                        tanamList.fold(0.0, (sum, t) => sum + t.luasTanam);
                    final double sisaLahan = kebun.luasKebun - luasTanam;

                    return GestureDetector(
                      onTap: () => Get.toNamed(
                        '/detail-kebun',
                        arguments: kebun,
                      ),
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        elevation: 3,
                        shadowColor: primaryGreen.withOpacity(0.15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// ================= HEADER =================
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      kebun.lokasi,
                                      style: GoogleFonts.inter(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: primaryGreen,
                                      ),
                                    ),
                                  ),
                                  _statusBadge(sudahTanam),
                                ],
                              ),

                              const SizedBox(height: 12),
                              Divider(
                                color: primaryGreen.withOpacity(0.2),
                              ),

                              /// ================= INFO =================
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _info("Luas", "${kebun.luasKebun} m²"),
                                  _info(
                                      "Tertanam",
                                      sudahTanam
                                          ? "$luasTanam m²"
                                          : "-"),
                                  _info("Sisa", "$sisaLahan m²"),
                                ],
                              ),

                              /// ================= CATATAN =================
                              if (kebun.catatan != null &&
                                  kebun.catatan!.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Text(
                                  "📝 ${kebun.catatan}",
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      }),

      /// ================= FAB =================
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryGreen,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          "Tambah Kebun",
          style: GoogleFonts.inter(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        onPressed: () => Get.toNamed('/tambah-kebun'),
      ),
    );
  }

  /// ================= WIDGET =================
  Widget _statusBadge(bool sudahTanam) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: sudahTanam ? const Color(0xFF81C784) : const Color(0xFFFFCC80),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        sudahTanam ? "Sudah Tanam" : "Belum Tanam",
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: sudahTanam ? const Color(0xFF1B5E20) : const Color(0xFFEF6C00),
        ),
      ),
    );
  }

  Widget _info(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            color: primaryGreen,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
