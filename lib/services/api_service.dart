import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Hozircha local API — keyinroq serverga o'zgartiramiz
  static const String baseUrl = 'http://192.168.0.219:5064/api';
  // Real telefon uchun kompyuteringiz IP si:
  // static const String baseUrl = 'http://192.168.0.219:5000/api';

  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final http.Client _client = http.Client();

  // GET
  Future<dynamic> get(String endpoint) async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Xato: ${response.statusCode}');
    } catch (e) {
      throw Exception('Ulanish xatosi: $e');
    }
  }

  // POST
  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      throw Exception('Xato: ${response.statusCode}');
    } catch (e) {
      throw Exception('Ulanish xatosi: $e');
    }
  }

  // PUT
  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await _client.put(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      throw Exception('Xato: ${response.statusCode}');
    } catch (e) {
      throw Exception('Ulanish xatosi: $e');
    }
  }

  // DELETE
  Future<bool> delete(String endpoint) async {
    try {
      final response = await _client.delete(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {'Content-Type': 'application/json'},
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      throw Exception('Ulanish xatosi: $e');
    }
  }
}