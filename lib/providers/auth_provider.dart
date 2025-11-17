import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  // Mock storage users (for demo)
  final List<Map<String, String>> _users = [];

  /// REGISTER (mock)
  void register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    // simpan ke storage mock
    _users.add({
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    });

    // auto-login setelah register
    _user = UserModel(name: name, email: email, phone: phone);
    notifyListeners();
  }

  /// LOGIN (mock)
  bool login({required String email, required String password}) {
    final found = _users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (found.isNotEmpty) {
      _user = UserModel(
        name: found['name']!,
        email: found['email']!,
        phone: found['phone']!,
      );
      notifyListeners();
      return true;
    }

    return false;
  }

  /// UPDATE PROFILE
  void updateProfile({String? name, String? email, String? phone}) {
    if (_user == null) return;
    _user = _user!.copyWith(name: name, email: email, phone: phone);
    notifyListeners();
  }

  /// LOGOUT
  void logout() {
    _user = null;
    notifyListeners();
  }

  // /// Mock helper: seed a demo user (optional)
  // void seedDemoUser() {
  //   if (_users.isEmpty) {
  //     _users.add({
  //       'name': 'Demo User',
  //       'email': 'demo@example.com',
  //       'phone': '081234567890',
  //       'password': '123456',
  //     });
  //   }
  // }
}
