import 'package:app_avocado/app/modules/tanam/models/tanam_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/kebun_model.dart';
import '../service/api_service.dart';

class KebunController extends GetxController {
  final box = GetStorage();

  final kebunList = <KebunModel>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchKebun();
  }

  /// ================= GET KEBUN =================
  Future<void> fetchKebun() async {
    try {
      isLoading.value = true;

      final token = box.read('token');
      if (token == null) {
        Get.snackbar(
          "Error",
          "Sesi berakhir, silakan login ulang",
        );
        return;
      }

      final result = await ApiService.getKebun(token: token);
      kebunList.assignAll(result);

    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString().replaceAll("Exception:", "").trim(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// ================= TAMBAH KEBUN =================
  Future<void> tambahKebun({
  required String lokasi,
  required double luasKebun,
  String? catatan,
  required List<TanamModel> tanam,
}) async {
  try {
    isLoading.value = true;

    final token = box.read('token');
    if (token == null) {
      Get.snackbar("Error", "Token tidak ditemukan");
      return;
    }

    final kebun = KebunModel(
      lokasi: lokasi,
      luasKebun: luasKebun,
      catatan: catatan,
      tanam: tanam, // ✅ LANGSUNG LIST
    );

    await ApiService.tambahKebun(
      kebun: kebun,
      token: token,
    );

    Get.back(); // tutup halaman tambah

    await fetchKebun(); // refresh dari server (AMAN)

    Get.snackbar(
      "Sukses",
      "Kebun berhasil ditambahkan",
    );
  } catch (e) {
    Get.snackbar(
      "Error",
      e.toString().replaceAll("Exception:", "").trim(),
    );
  } finally {
    isLoading.value = false;
  }
}

}
