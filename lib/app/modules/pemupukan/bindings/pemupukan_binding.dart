import 'package:get/get.dart';

import '../controllers/pemupukan_controller.dart';

class PemupukanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PemupukanController>(
      () => PemupukanController(),
    );
  }
}
