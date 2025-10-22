import 'package:app_avocado/app/modules/kebun/controllers/kebun_controller.dart';
import 'package:app_avocado/app/modules/main_nav/controllers/main_nav_controller.dart';
import 'package:get/get.dart';



class MainNavBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainNavController());
    Get.lazyPut(() => KebunController());
  }
}
