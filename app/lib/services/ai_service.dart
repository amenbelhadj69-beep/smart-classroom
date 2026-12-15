// lib/services/ai_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  final String baseUrl = "http://10.0.2.2:8001"; // Adresse de ton API FastAPI

  Future<Map<String, dynamic>> getRoomState() async {
    final response = await http.get(Uri.parse("$baseUrl/room_state"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to fetch room state");
    }
  }
}
