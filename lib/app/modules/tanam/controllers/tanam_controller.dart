import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TanamController extends GetxController {
  final luasKebunController = TextEditingController();
  final tanggalTanamController = TextEditingController();
  final jenisBenihController = TextEditingController();
  final jumlahBibitController = TextEditingController();
  final jumlahPohonController = TextEditingController();
  final polaTanamController = TextEditingController();
  final catatanController = TextEditingController();

  var listTanam = <Map<String, dynamic>>[].obs;

  void pilihTanggalTanam(BuildContext context) async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (tanggal != null) {
      tanggalTanamController.text =
          "${tanggal.day}/${tanggal.month}/${tanggal.year}";
    }
  }

  void simpanDataTanam() {
    if (luasKebunController.text.isEmpty ||
        tanggalTanamController.text.isEmpty ||
        jenisBenihController.text.isEmpty ||
        jumlahBibitController.text.isEmpty ||
        jumlahPohonController.text.isEmpty ||
        polaTanamController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Semua field wajib diisi!",
        backgroundColor: Colors.red[100],
        colorText: Colors.red[800],
      );
      return;
    }

    listTanam.add({
      "luas": luasKebunController.text,
      "tanggal": tanggalTanamController.text,
      "jenisBenih": jenisBenihController.text,
      "jumlahBibit": jumlahBibitController.text,
      "jumlahPohon": jumlahPohonController.text,
      "polaTanam": polaTanamController.text,
      "catatan": catatanController.text,
    });

    // Kosongkan form
    luasKebunController.clear();
    tanggalTanamController.clear();
    jenisBenihController.clear();
    jumlahBibitController.clear();
    jumlahPohonController.clear();
    polaTanamController.clear();
    catatanController.clear();

    Get.snackbar(
      "Berhasil",
      "Data penanaman berhasil disimpan!",
      backgroundColor: Colors.green[100],
      colorText: const Color(0xFF1B5E20),
    );
  }
}
