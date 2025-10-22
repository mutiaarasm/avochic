import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../routes/app_pages.dart';

class JobsView extends StatelessWidget {
  const JobsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // background putih
      appBar: AppBar(
        title: Text(
          'Aktivitas',
          style: GoogleFonts.inter(
            color: const Color(0xFF1B5E20),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Grid Aktivitas
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildJobItem(Icons.spa, 'Tanam', () => Get.toNamed(Routes.TANAM)),
                _buildJobItem(Icons.local_florist, 'Panen', () => Get.toNamed(Routes.PANEN)),
                _buildJobItem(Icons.water_drop_outlined, 'Penyiraman', () => Get.toNamed(Routes.PENYIRAMAN)),
                _buildJobItem(Icons.eco_outlined, 'Pemupukan', () => Get.toNamed(Routes.PEMUPUKAN)),
                _buildJobItem(Icons.assignment_outlined, 'Laporan', () => Get.toNamed(Routes.LAPORAN)),
              ],
            ),
            const SizedBox(height: 28),

            // Aktivitas terbaru
            Text(
              "Aktivitas Terbaru",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1B5E20),
              ),
            ),
            const SizedBox(height: 12),
            _buildRecentActivity("Penyiraman blok A selesai", "Hari ini, 08:00"),
            _buildRecentActivity("Pemupukan blok B", "Kemarin, 16:45"),
            _buildRecentActivity("Panen 25kg Avocado", "2 hari lalu"),
          ],
        ),
      ),
    );
  }

  Widget _buildJobItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // kotak putih
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF1B5E20).withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFF1B5E20), // lingkaran hijau
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 28), // icon putih
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1B5E20),
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentActivity(String title, String time) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: Colors.green[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.check_circle_outline, color: Color(0xFF1B5E20)),
      ),
      title: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[800],
        ),
      ),
      subtitle: Text(
        time,
        style: GoogleFonts.inter(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
    );
  }
}
