import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../kebun/controllers/kebun_controller.dart';
import '../models/penyiraman_model.dart';

class PenyiramanController extends GetxController {
  final KebunController kebunController = Get.find();

  var penyiramanList = <PenyiramanModel>[].obs;

  var kebunDipilih = "".obs;
  var frekuensiDipilih = "Harian".obs;
  var jamDipilih = "".obs;
  var catatanC = "".obs;

  final List<String> listFrekuensi = ["Harian", "2x Seminggu", "Mingguan"];

  void tambahJadwal() {
    if (kebunDipilih.value.isEmpty || jamDipilih.value.isEmpty) {
      Get.snackbar(
        "Gagal",
        "Silakan pilih kebun dan jam terlebih dahulu",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    final newData = PenyiramanModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      kebun: kebunDipilih.value,
      frekuensi: frekuensiDipilih.value,
      jam: jamDipilih.value,
      catatan: catatanC.value,
    );

    penyiramanList.add(newData);
    Get.back();

    Get.snackbar(
      "Berhasil",
      "Jadwal penyiraman berhasil ditambahkan",
      backgroundColor: Colors.white,
      colorText: const Color(0xFF1B5E20),
    );
  }

  void hapusJadwal(String id) {
    penyiramanList.removeWhere((e) => e.id == id);
  }
}
