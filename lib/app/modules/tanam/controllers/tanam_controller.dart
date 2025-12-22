import 'package:get/get.dart';

class TanamItem {
  String nama;
  int jumlah;
  String tanggal;

  TanamItem({
    required this.nama,
    required this.jumlah,
    required this.tanggal,
  });
}

class TanamController extends GetxController {
  var listTanam = <TanamItem>[].obs;

  void addTanam(String nama, int jumlah, String tanggal) {
    listTanam.add(TanamItem(nama: nama, jumlah: jumlah, tanggal: tanggal));
  }
}
