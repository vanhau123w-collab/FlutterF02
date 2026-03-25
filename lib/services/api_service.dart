import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class ApiService {
  // Use 10.0.2.2 for Android Emulator, localhost for iOS/Web
  static const String baseUrl = 'http://10.0.2.2:3001/api';
  
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // Helper for headers with JWT
  Future<Map<String, String>> _getHeaders() async {
    final token = await AuthService.getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // --- REGISTRATION ---

  Future<Map<String, dynamic>> sendRegistrationOtp({
    required String email,
    required String username,
    String? fullName,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/send-registration-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'username': username,
        'fullName': fullName ?? username,
      }),
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> verifyRegistrationOtp({
    required String email,
    required String otpCode,
    required String username,
    required String password,
    required String fullName,
    String? phoneNumber,
    String role = 'USER',
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/verify-registration-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'otpCode': otpCode,
        'username': username,
        'password': password,
        'fullName': fullName,
        'phoneNumber': phoneNumber,
        'role': role,
      }),
    );
    return jsonDecode(response.body);
  }

  // --- LOGIN ---

  Future<Map<String, dynamic>> login({
    required String emailOrUsername,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'emailOrUsername': emailOrUsername,
        'password': password,
      }),
    );
    
    final data = jsonDecode(response.body);
    if (response.statusCode == 200 && data['success'] == true) {
      if (data['token'] != null) {
        await AuthService.saveToken(data['token']);
      }
    }
    return data;
  }

  // --- FORGOT PASSWORD ---

  Future<Map<String, dynamic>> sendPasswordResetOtp({required String email}) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/send-password-reset-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );
    return jsonDecode(response.body);
  }

  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String otpCode,
    required String newPassword,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/reset-password-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'otpCode': otpCode,
        'newPassword': newPassword,
      }),
    );
    return jsonDecode(response.body);
  }

  // --- LOGOUT ---
  Future<Map<String, dynamic>> logout() async {
    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/auth/logout'),
      headers: headers,
    );
    await AuthService.logout();
    return jsonDecode(response.body);
  }
}
