import 'package:app_avocado/app/modules/tanam/models/tanam_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/kebun_controller.dart';

class TambahKebunView extends StatefulWidget {
  const TambahKebunView({super.key});

  @override
  State<TambahKebunView> createState() => _TambahKebunViewState();
}

class _TambahKebunViewState extends State<TambahKebunView> {
  final c = Get.find<KebunController>();

  final lokasiC = TextEditingController();
  final luasKebunC = TextEditingController();
  final catatanC = TextEditingController();

  /// TANAMAN
  final jenisTanamanC = TextEditingController();
  final jumlahTanamanC = TextEditingController();
  final luasTanamC = TextEditingController();

  DateTime? tanggalTanam;
  bool sudahTanam = false;

  static const Color primaryGreen = Color(0xFF1B5E20);

  @override
  void dispose() {
    lokasiC.dispose();
    luasKebunC.dispose();
    catatanC.dispose();
    jenisTanamanC.dispose();
    jumlahTanamanC.dispose();
    luasTanamC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: primaryGreen),
        title: Text(
          "Tambah Kebun",
          style: GoogleFonts.inter(
            color: primaryGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _section("Informasi Kebun"),
            _input(lokasiC, "Lokasi Kebun"),
            _input(luasKebunC, "Luas Kebun (m²)", isNumber: true),
            _input(catatanC, "Catatan"),

            const SizedBox(height: 16),

            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                "Sudah ada tanaman",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  color: primaryGreen,
                ),
              ),
              value: sudahTanam,
              activeColor: primaryGreen,
              onChanged: (v) => setState(() => sudahTanam = v),
            ),

            /// ================= FORM TANAMAN =================
            if (sudahTanam) ...[
              const SizedBox(height: 10),
              _section("Informasi Tanaman"),
              _input(jenisTanamanC, "Jenis Tanaman"),
              _input(jumlahTanamanC, "Jumlah Tanaman", isNumber: true),
              _input(luasTanamC, "Luas Tanam (m²)", isNumber: true),

              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _pickTanggal,
                child: Text(
                  tanggalTanam == null
                      ? "Pilih Tanggal Tanam"
                      : "Tanggal Tanam: ${_formatDate(tanggalTanam!)}",
                ),
              ),
            ],

            const SizedBox(height: 30),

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
                onPressed: _submit,
                child: Text(
                  "Simpan Kebun",
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _pickTanggal() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => tanggalTanam = picked);
    }
  }

  void _submit() {
    final lokasi = lokasiC.text.trim();
    final luasKebun = double.tryParse(luasKebunC.text) ?? 0.0;

    if (lokasi.isEmpty || luasKebun <= 0) {
      Get.snackbar("Error", "Lokasi dan luas kebun wajib diisi");
      return;
    }

    final List<TanamModel> tanamList = [];

if (sudahTanam) {
  final jumlah = int.tryParse(jumlahTanamanC.text) ?? 0;
  final luasTanam = double.tryParse(luasTanamC.text) ?? 0.0;

  if (jenisTanamanC.text.isEmpty ||
      jumlah <= 0 ||
      luasTanam <= 0 ||
      tanggalTanam == null) {
    Get.snackbar("Error", "Data tanaman belum lengkap");
    return;
  }

  if (luasTanam > luasKebun) {
    Get.snackbar(
      "Error",
      "Luas tanam tidak boleh melebihi luas kebun",
    );
    return;
  }

  tanamList.add(
    TanamModel(
      jenisTanaman: jenisTanamanC.text,
      jumlahTanaman: jumlah,
      luasTanam: luasTanam,
      tanggalTanam: tanggalTanam!,
    ),
  );
}


    c.tambahKebun(
      lokasi: lokasi,
      luasKebun: luasKebun,
      catatan: catatanC.text,
      tanam: tanamList,
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          title,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            color: primaryGreen,
            fontSize: 15,
          ),
        ),
      );

  Widget _input(
    TextEditingController c,
    String label, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}-${date.month}-${date.year}";
  }
}
