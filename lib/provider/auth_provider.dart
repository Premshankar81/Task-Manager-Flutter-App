import 'package:flutter/material.dart';
import 'package:task_manager/provider/user.dart';
import 'package:task_manager/repository/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  UserModel? user;
  bool loading = false;

  Future<Map<String, dynamic>> login(String email, String password) async {
    loading = true;
    notifyListeners();

    final res = await _repo.login(email, password);

    if (res["status"] == 200) {
      user = res["user"];
    }

    loading = false;
    notifyListeners();
    return res;
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    loading = true;
    notifyListeners();

    final res = await _repo.register(name, email, password);

    loading = false;
    notifyListeners();
    return res;
  }

  Future<void> logout() async {
    await _repo.clearTokens();
    user = null;
    notifyListeners();
  }
}
