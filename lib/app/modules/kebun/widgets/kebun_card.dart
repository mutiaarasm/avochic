import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KebunCard extends StatelessWidget {
  final String nama;
  final String lokasi;
  final String tanaman;
  final int jumlahPohon;
  final double luas;
  final String tanggalTanam;
  final String? catatan;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const KebunCard({
    super.key,
    required this.nama,
    required this.lokasi,
    required this.tanaman,
    required this.jumlahPohon,
    required this.luas,
    required this.tanggalTanam,
    this.catatan,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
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
                    radius: 28,
                    backgroundColor: Colors.green[50],
                    backgroundImage: const AssetImage("assets/images/avocado2.png"),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(nama, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20))),
                        Text(lokasi, style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[700])),
                      ],
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.edit, color: Colors.green), onPressed: onEdit),
                  IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: onDelete),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoTile("Tanaman", tanaman),
                  _infoTile("Pohon", "$jumlahPohon"),
                  _infoTile("Luas", "$luas m²"),
                ],
              ),
              const SizedBox(height: 10),
              Text("📅 Tanggal Tanam: $tanggalTanam", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[700])),
              if (catatan != null && catatan!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text("📝 Catatan: $catatan", style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[700])),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: const Color(0xFF1B5E20))),
        Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[700])),
      ],
    );
  }
}
