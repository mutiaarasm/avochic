import 'package:get/get.dart';
import '../controllers/tanam_controller.dart';

class TanamBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TanamController>(() => TanamController());
  }
}
