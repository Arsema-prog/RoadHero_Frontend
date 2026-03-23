import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthRemoteDataSource {
  final String baseUrl = "http://34.254.56.65/api/v1/driver/auth";

  // HELPER: Cleans and formats phone number
  String _cleanPhone(String phone) {
    String cleaned = phone.trim().replaceAll(RegExp(r'\s+|-|\(|\)'), '');
    if (cleaned.startsWith('0')) cleaned = cleaned.substring(1);
    if (cleaned.startsWith('+251')) return cleaned;
    if (cleaned.startsWith('251')) return '+$cleaned';
    return '+251$cleaned';
  }

  // 1. REGISTER
  Future<bool> registerUser({
    required String fullName,
    required String phoneNumber,
    required String password,
  }) async {
    final String url = '$baseUrl/register';
    final Map<String, dynamic> body = {
      "phone_number": _cleanPhone(phoneNumber),
      "full_name": fullName.trim(),
      "password": password.trim(),
    };

    print("--- [API: REGISTER] ---");
    print("URL: $url");
    print("Payload: ${jsonEncode(body)}");

    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    print("Status: ${response.statusCode}");
    print("Response: ${response.body}");

    if (response.statusCode == 201 || response.statusCode == 200) {
      // THE OTP/DEBUG CODE IS USUALLY IN THIS RESPONSE BODY
      return true;
    } else {
      throw Exception(jsonDecode(response.body)['message'] ?? "Registration failed");
    }
  }

  // 2. VERIFY OTP
  Future<bool> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    final String url = '$baseUrl/verify-otp';
    final Map<String, dynamic> body = {
      "phone_number": _cleanPhone(phoneNumber),
      "otp": otp.trim(),
    };

    print("--- [API: VERIFY OTP] ---");
    print("URL: $url");
    print("Payload: ${jsonEncode(body)}");

    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    print("Status: ${response.statusCode}");
    print("Response: ${response.body}");

    if (response.statusCode == 200) {
      return true;
    } else {
      // Fallback for Integer OTP
      try {
        final retryResponse = await http.post(
          Uri.parse(url),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            "phone_number": _cleanPhone(phoneNumber),
            "otp": int.parse(otp.trim()), 
          }),
        );
        print("Retry (Int OTP) Status: ${retryResponse.statusCode}");
        if (response.statusCode == 200 || response.statusCode == 201) return true;
      } catch (_) {}

      final errorData = jsonDecode(response.body);
      throw Exception(errorData['message'] ?? "Invalid OTP code");
    }
  }

  // 3. LOGIN
  Future<Map<String, dynamic>> login({
    required String phoneNumber,
    required String password,
  }) async {
    final String url = '$baseUrl/login';
    final Map<String, dynamic> body = {
      "phone_number": _cleanPhone(phoneNumber),
      "password": password.trim(),
    };

    print("--- [API: LOGIN] ---");
    print("URL: $url");
    print("Payload: ${jsonEncode(body)}");

    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    print("Status: ${response.statusCode}");
    print("Response: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body)['data'];
    } else {
      throw Exception(jsonDecode(response.body)['message'] ?? "Login failed");
    }
  }
}