import 'dart:async';
import 'package:get/get.dart';

class SplashController extends GetxController {
  var isVisible = false.obs;

  @override
  void onInit() {
    super.onInit();

    // animasi muncul logo
    Future.delayed(const Duration(milliseconds: 300), () {
      isVisible.value = true;
    });

    // pindah ke home setelah 3 detik
    Timer(const Duration(seconds: 10), () {
      Get.offAllNamed('/login');
    });
  }
}
