import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/farmer.dart';

class ApiService {
  static const String baseUrl = "http://localhost:3000";

  static Future<void> saveFarmer(Farmer farmer) async {
    await http.post(
      Uri.parse("$baseUrl/farmers"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(farmer.toJson()),
    );
  }

  static Future<List<Farmer>> fetchFarmers() async {
    print("API called: fetching farmers");
    final response = await http.get(Uri.parse("$baseUrl/farmers"));
    final List data = jsonDecode(response.body);
    return data.map((e) => Farmer.fromJson(e)).toList();
  }
}
