import 'package:app_avocado/app/modules/tanam/models/tanam_model.dart';

class KebunModel {
  final String lokasi;
  final double luasKebun;
  final String? catatan;
  final String? createdAt;
  final double? sisaLahan;
  final List<TanamModel> tanam; // 🔑 LIST

  KebunModel({
    required this.lokasi,
    required this.luasKebun,
    this.catatan,
    this.createdAt,
    this.sisaLahan,
    required this.tanam,
  });

  factory KebunModel.fromJson(Map<String, dynamic> json) {
    return KebunModel(
      lokasi: json['lokasi'],
      luasKebun: (json['luas_kebun'] as num).toDouble(),
      catatan: json['catatan'],
      createdAt: json['created_at'],
      sisaLahan: json['sisa_lahan'] != null
          ? (json['sisa_lahan'] as num).toDouble()
          : null,

      /// 🔑 FIX UTAMA
      tanam: json['tanam'] is List
          ? (json['tanam'] as List)
              .map((e) => TanamModel.fromJson(e))
              .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lokasi': lokasi,
      'luas_kebun': luasKebun,
      'catatan': catatan,
    };
  }
}
