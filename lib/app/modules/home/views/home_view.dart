import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),

      // ===========================
      // CUSTOM APP BAR STYLE PREMIUM
      // ===========================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 80,
        title: Row(
          children: [
            // FOTO PROFIL
            CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage("assets/profile_dummy.jpg"),
            ),

            const SizedBox(width: 12),

            // GREETING
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good Morning!",
                  style: GoogleFonts.inter(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                Text(
                  "Petani Jaya",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const Spacer(),

            // ICON NOTIF
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Color(0xFF1B5E20),
                size: 28,
              ),
            ),
          ],
        ),
      ),

      // ===========================
      // BODY
      // ===========================
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _activeGardenCard(),
            const SizedBox(height: 20),

            _sectionTitle("Aktivitas Hari Ini"),
            _activityTodayCard(),
            const SizedBox(height: 20),

            _sectionTitle("Jadwal Penyiraman"),
            _scheduleCalendar(),
            const SizedBox(height: 20),

            _sectionTitle("Riwayat Aktivitas"),
            _historyList(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ===========================
  // CARD: KEBUN AKTIF
  // ===========================
  Widget _activeGardenCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [
          // Badge Hijau
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.yard_rounded,
                size: 30, color: Color(0xFF1B5E20)),
          ),
          const SizedBox(width: 15),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "5 Kebun Aktif",
                style: GoogleFonts.poppins(
                    fontSize: 17, fontWeight: FontWeight.bold),
              ),
              Text(
                "Terupdate 5 menit lalu",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // ===========================
  // TITLE SECTION
  // ===========================
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  // ===========================
  // CARD: AKTIVITAS HARI INI
  // ===========================
  Widget _activityTodayCard() {
    return _listContainer([
      "Siram Kebun A",
      "Cek daun Kebun B",
      "Pupuk Kebun C",
    ]);
  }

  // ===========================
  // CARD: RIWAYAT
  // ===========================
  Widget _historyList() {
    return _listContainer([
      "2 Des — Panen Kebun A",
      "1 Des — Menyiram Kebun C",
      "30 Nov — Pupuk Kebun B",
    ]);
  }

  // ===========================
  // CARD REUSABLE LIST
  // ===========================
  Widget _listContainer(List<String> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            offset: const Offset(0, 4),
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: Column(
        children: items.map((text) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Icon(Icons.fiber_manual_record,
                    size: 10, color: Colors.green[700]),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(text, style: GoogleFonts.poppins(fontSize: 14)),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ===========================
// JADWAL PENYIRAMAN & PEMUPUKAN
// ===========================
Widget _scheduleCalendar() {
  // Contoh data jadwal (bisa diganti dengan API)
  List<Map<String, dynamic>> schedule = [
    {
      "type": "Penyiraman",
      "icon": Icons.water_drop_rounded,
      "color": Colors.blue,
      "garden": "Kebun A",
      "time": "07:00",
      "date": "Hari Ini"
    },
    {
      "type": "Pemupukan",
      "icon": Icons.eco_rounded,
      "color": Colors.brown,
      "garden": "Kebun C",
      "time": "15:30",
      "date": "Hari Ini"
    },
    {
      "type": "Penyiraman",
      "icon": Icons.water_drop_rounded,
      "color": Colors.blue,
      "garden": "Kebun B",
      "time": "07:00",
      "date": "Besok"
    },
  ];

  return Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          blurRadius: 10,
          offset: const Offset(0, 4),
          color: Colors.black.withOpacity(0.06),
        ),
      ],
    ),
    child: Column(
      children: schedule.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ICON
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: item["color"].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  item["icon"],
                  color: item["color"],
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),

              // DETAIL TEKS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${item["type"]} - ${item["garden"]}",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      "${item["date"]} • ${item["time"]}",
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              // STATUS BADGE
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFD7F3D3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Terjadwal",
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF1B5E20),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    ),
  );
}

}
