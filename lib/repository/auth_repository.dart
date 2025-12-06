import 'dart:convert';
import 'package:task_manager/provider/user.dart';
import 'package:task_manager/services/api_client.dart';
import 'package:task_manager/services/auth_service.dart';
import 'package:task_manager/constants/constants.dart';

class AuthRepository {
  final AuthService _service = AuthService();

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _service.login(email, password);
    final body = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final access = body['accessToken'];
      final refresh = body['refreshToken'];
      final userData = body['user'];

      await ApiClient.storage.write(key: ACCESS_KEY, value: access);
      await ApiClient.storage.write(key: REFRESH_KEY, value: refresh);

      return {
        "status": 200,
        "message": body['message'],
        "user": UserModel.fromJson(userData),
      };
    }

    return {"status": response.statusCode, "message": body['message']};
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    final response = await _service.register(name, email, password);
    final body = jsonDecode(response.body);

    return {
      "status": response.statusCode,
      "message": body['message'] ?? "Registration complete",
    };
  }

  Future<void> clearTokens() async {
    await ApiClient.storage.deleteAll();
  }
}
