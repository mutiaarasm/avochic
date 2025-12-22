class PenyiramanModel {
  final String id;
  final String kebun;
  final String frekuensi;
  final String jam;
  final String catatan;

  PenyiramanModel({
    required this.id,
    required this.kebun,
    required this.frekuensi,
    required this.jam,
    this.catatan = "",
  });
}