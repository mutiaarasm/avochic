import 'package:get/get.dart';

import '../controllers/penyiraman_controller.dart';

class PenyiramanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PenyiramanController>(
      () => PenyiramanController(),
    );
  }
}
