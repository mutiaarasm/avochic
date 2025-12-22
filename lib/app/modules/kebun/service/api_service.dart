import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kebun_model.dart';

class ApiService {
  static const String baseUrl =
      'https://calm-arachnid-curious.ngrok-free.app/api';

  static Map<String, String> headers({String? token}) => {
        "Content-Type": "application/json",
        if (token != null) "Authorization": "Bearer $token",
      };

  /// ================= GET KEBUN =================
  static Future<List<KebunModel>> getKebun({String? token}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/kebun'),
      headers: headers(token: token),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final data = decoded['data'] as List<dynamic>;
      return data
          .map((e) => KebunModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    throw Exception("Gagal mengambil data kebun");
  }

  /// ================= TAMBAH KEBUN =================
  static Future<KebunModel> tambahKebun({
    required KebunModel kebun,
    String? token,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/kebun'),
      headers: headers(token: token),
      body: jsonEncode(kebun.toJson()),
    );

    print("RAW RESPONSE KEBUN 👉 ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      return KebunModel.fromJson(decoded['data']);
    }

    throw Exception("Gagal menambah kebun");
  }
}
