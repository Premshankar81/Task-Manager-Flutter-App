import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:task_manager/constants/constants.dart';

class AuthService {
  Future<http.Response> login(String email, String password) {
    return http.post(
      Uri.parse('$BASE_URL/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
  }

  Future<http.Response> register(String name, String email, String password) {
    return http.post(
      Uri.parse('$BASE_URL/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
  }
}
