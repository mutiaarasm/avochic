import 'package:get/get.dart';
import '../controllers/kebun_controller.dart';

class KebunBinding extends Bindings {
  @override
  void dependencies() {
    // Ini cukup sekali
    Get.put(KebunController(), permanent: true);
  }
}
