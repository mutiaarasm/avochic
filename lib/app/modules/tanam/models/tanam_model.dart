class TanamModel {
  final String jenisTanaman;
  final int jumlahTanaman;
  final double luasTanam;
  final DateTime tanggalTanam;

  TanamModel({
    required this.jenisTanaman,
    required this.jumlahTanaman,
    required this.luasTanam,
    required this.tanggalTanam,
  });

  factory TanamModel.fromJson(Map<String, dynamic> json) {
    return TanamModel(
      jenisTanaman: json['jenis_tanaman'],
      jumlahTanaman: json['jumlah_tanaman'],
      luasTanam: double.parse(json['luas_tanam'].toString()),
      tanggalTanam: DateTime.parse(json['tanggal_tanam']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jenis_tanaman': jenisTanaman,
      'jumlah_tanaman': jumlahTanaman,
      'luas_tanam': luasTanam,
      'tanggal_tanam': tanggalTanam.toIso8601String(),
    };
  }
}
