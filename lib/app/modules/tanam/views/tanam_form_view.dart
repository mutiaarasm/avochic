import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/tanam_controller.dart';

class TanamFormView extends StatefulWidget {
  const TanamFormView({super.key});

  @override
  State<TanamFormView> createState() => _TanamFormViewState();
}

class _TanamFormViewState extends State<TanamFormView> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final namaC = TextEditingController();
  final jumlahC = TextEditingController();
  final tanggalC = TextEditingController();
  final notesC = TextEditingController();

  // Dropdown values
  final lokasiOptions = ['Blok A', 'Blok B', 'Blok C', 'Greenhouse'];
  final statusOptions = ['Baru Ditanam', 'Tumbuh', 'Siap Panen'];

  String lokasiSelected = 'Blok A';
  String statusSelected = 'Baru Ditanam';

  File? pickedImage;

  @override
  void dispose() {
    namaC.dispose();
    jumlahC.dispose();
    tanggalC.dispose();
    notesC.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );

    if (picked != null) {
      tanggalC.text =
          "${picked.year}-${_two(picked.month)}-${_two(picked.day)}";
    }
  }

  String _two(int n) => n < 10 ? "0$n" : "$n";

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final controller = Get.find<TanamController>();

    final payload = {
      "nama_tanaman": namaC.text.trim(),
      "jumlah_bibit": int.tryParse(jumlahC.text) ?? 0,
      "tanggal_tanam": tanggalC.text.trim(),
      "lokasi": lokasiSelected,
      "status": statusSelected,
      "notes": notesC.text.trim(),
      "photo": pickedImage?.path,
    };

    // Sementara pakai fungsi lama untuk kompatibilitas
    controller.addTanam(
      namaC.text.trim(),
      int.tryParse(jumlahC.text.trim()) ?? 0,
      tanggalC.text.trim(),
    );

    debugPrint("📌 PAYLOAD TANAM: $payload");

    Get.snackbar(
      "Berhasil",
      "Data tanaman berhasil disimpan",
      backgroundColor: const Color(0xFFDFF6E9),
      colorText: const Color(0xFF1B5E20),
      snackPosition: SnackPosition.BOTTOM,
    );

    Get.back();
  }

  void _pickImagePlaceholder() {
    Get.snackbar(
      "Info",
      "Fitur upload foto belum tersedia",
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: Text(
          "Tambah Tanaman",
          style: GoogleFonts.inter(
            color: const Color(0xFF1B5E20),
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // FOTO + 2 INPUT ATAS
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: _pickImagePlaceholder,
                      child: Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius: BorderRadius.circular(14),
                          border:
                              Border.all(color: Colors.green.shade100, width: 1),
                        ),
                        child: pickedImage == null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.camera_alt_outlined,
                                      color: Color(0xFF1B5E20)),
                                  const SizedBox(height: 6),
                                  Text("Foto",
                                      style: GoogleFonts.inter(fontSize: 12)),
                                ],
                              )
                            : ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.file(
                                  pickedImage!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        children: [
                          _input(
                            controller: namaC,
                            label: "Nama Tanaman *",
                            validator: (v) => v!.isEmpty
                                ? "Nama tanaman wajib diisi"
                                : null,
                          ),
                          const SizedBox(height: 12),
                          _input(
                            controller: jumlahC,
                            label: "Jumlah Bibit *",
                            type: TextInputType.number,
                            validator: (v) {
                              if (v!.isEmpty) return "Jumlah wajib diisi";
                              if (int.tryParse(v) == null) {
                                return "Jumlah harus angka";
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 16),

                // TANGGAL TANAM
                _input(
                  controller: tanggalC,
                  label: "Tanggal Tanam *",
                  readOnly: true,
                  onTap: _pickDate,
                  suffix: const Icon(Icons.calendar_month_rounded),
                  validator: (v) =>
                      v!.isEmpty ? "Tanggal tanam wajib diisi" : null,
                ),

                const SizedBox(height: 14),

                // DROPDOWN LOKASI + STATUS
                Row(
                  children: [
                    Expanded(
                      child: _dropdown(
                        label: "Lokasi / Blok",
                        value: lokasiSelected,
                        items: lokasiOptions,
                        onChanged: (v) => setState(() => lokasiSelected = v!),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _dropdown(
                        label: "Status",
                        value: statusSelected,
                        items: statusOptions,
                        onChanged: (v) => setState(() => statusSelected = v!),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 14),

                // NOTES
                _input(
                  controller: notesC,
                  label: "Catatan (opsional)",
                  minLines: 3,
                  maxLines: 5,
                ),

                const SizedBox(height: 20),

                // BUTTON SAVE
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _save,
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
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 6),
                Text(
                  "* Wajib diisi",
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.grey),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- COMPONENTS ----------------

  Widget _input({
    required TextEditingController controller,
    required String label,
    String? Function(String?)? validator,
    TextInputType? type,
    bool readOnly = false,
    VoidCallback? onTap,
    Widget? suffix,
    int? minLines,
    int? maxLines,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: type,
      readOnly: readOnly,
      onTap: onTap,
      minLines: minLines,
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        suffixIcon: suffix,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
