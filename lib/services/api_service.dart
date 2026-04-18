import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://10.0.2.2:5000";
  // android emulator: http://10.0.2.2:5000

// static const String baseUrl = "http://127.0.0.1:5000";

//web chrome: http://localhost:5000 

  // 🔹 LOGIN
  static Future<Map<String, dynamic>> login(
      String email, String password) async {

    final response = await http.post(
      Uri.parse("$baseUrl/parent/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );

    return jsonDecode(response.body);
  }

  // 🔹 SIGNUP
  static Future<Map<String, dynamic>> signup(
      String name, String email, String password, String studentId) async {

    final response = await http.post(
      Uri.parse("$baseUrl/parent/signup"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
        "studentId": studentId
      }),
    );

    return jsonDecode(response.body);
  }

  // 🔹 STATUS
  static Future<String> getStatus(String studentId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/student/status/$studentId"),
    );

    final data = jsonDecode(response.body);
    return data["status"];
  }
  
  // 🔹 LOCATION (✅ ADD HERE)
  static Future<String> getLocation(String studentId) async {
    final response = await http.get(
      Uri.parse("$baseUrl/student/location/$studentId"),
    );

    final data = jsonDecode(response.body);
    return data["location"];
  }
}
