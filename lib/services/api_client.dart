import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:task_manager/constants/constants.dart';

class ApiClient {
  static const FlutterSecureStorage storage = const FlutterSecureStorage();
  static String? _accessTokenCache;
  static Future<String?> getAccessToken() => storage.read(key: ACCESS_KEY);
  Future<String?> getRefreshToken() => storage.read(key: REFRESH_KEY);

  Future<http.Response> get(String path) async {
    var token = await getAccessToken();
    token ??= _accessTokenCache;
    print("Access Token $token");
    print(_accessTokenCache);
    final res = await http.get(
      Uri.parse('$BASE_URL$path'),
      headers: _headers("Bearer $token"),
    );
    if (res.statusCode == 401) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final newToken = await getAccessToken();
        return http.get(
          Uri.parse('$BASE_URL$path'),
          headers: _headers(newToken),
        );
      }
    }
    return res;
  }

  Future<http.Response> post(String path, {Map<String, dynamic>? body}) async {
    final token = await getAccessToken();
    final res = await http.post(
      Uri.parse('$BASE_URL$path'),
      headers: _headers(token),
      body: jsonEncode(body),
    );
    if (res.statusCode == 401) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final newToken = await getAccessToken();
        return http.post(
          Uri.parse('$BASE_URL$path'),
          headers: _headers(newToken),
          body: jsonEncode(body),
        );
      }
    }
    return res;
  }

  Future<http.Response> put(String path, {Map<String, dynamic>? body}) async {
    final token = await getAccessToken();
    final encodedBody = body == null ? null : jsonEncode(body);
    final res = await http.put(
      Uri.parse('$BASE_URL$path'),
      headers: _headers("Bearer $token"),
      body: encodedBody,
    );

    if (res.statusCode == 401) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final newToken = await getAccessToken();
        return http.put(
          Uri.parse('$BASE_URL$path'),
          headers: _headers(newToken),
          body: encodedBody,
        );
      }
    }

    return res;
  }

  Future<http.Response> delete(String path) async {
    final token = await getAccessToken();
    final res = await http.delete(
      Uri.parse('$BASE_URL$path'),
      headers: _headers(token),
    );
    if (res.statusCode == 401) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final newToken = await getAccessToken();
        return http.delete(
          Uri.parse('$BASE_URL$path'),
          headers: _headers(newToken),
        );
      }
    }
    return res;
  }

  Map<String, String> _headers(String? token) => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  Future<bool> _tryRefresh() async {
    final refresh = await getRefreshToken();
    if (refresh == null) return false;
    final res = await http.post(
      Uri.parse('$BASE_URL/auth/refresh'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'refreshToken': refresh}),
    );
    if (res.statusCode == 200) {
      final body = jsonDecode(res.body);
      final access =
          body['accessToken'] ?? body['access_token'] ?? body['access'];
      if (access != null) {
        await storage.write(key: ACCESS_KEY, value: access.toString());
        return true;
      }
    }
    return false;
  }

  static void setAccessTokenCache(String token) {
    _accessTokenCache = token;
  }
}
