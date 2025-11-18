// pastikan path file ini sama dengan yang kamu import di screen
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../endpoint.dart';
import '../models/user_model.dart';

class AuthAPI {
  // Fungsi register mengembalikan bool (true = berhasil)
  static Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final url = Uri.parse(Endpoint.register);

    final response = await http.post(
      url,
      headers: {"Accept": "application/json"},
      body: {
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
      },
    );

    // logging (opsional)
    // print("REGISTER STATUS: ${response.statusCode}");
    // print(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return true;
    }

    // coba decode pesan error dari backend
    try {
      final body = json.decode(response.body);
      final message = body['message'] ?? body['errors'] ?? 'Register gagal';
      throw Exception(message.toString());
    } catch (e) {
      throw Exception('Register gagal');
    }
  }

  static Future<bool> registerV2({
    required String name,
    required String email,
    required String password,
    required String jenisKelamin,
    required String profilePhoto,
    required int batchId,
    required int trainingId,
  }) async {
    final url = Uri.parse(Endpoint.register);

    final response = await http.post(
      url,
      headers: {"Accept": "application/json"},
      body: {
        "name": name,
        "email": email,
        "password": password,
        "jenis_kelamin": jenisKelamin,
        "profile_photo": profilePhoto,
        "batch_id": batchId.toString(),
        "training_id": trainingId.toString(),
      },
    );

    return response.statusCode == 200 || response.statusCode == 201;
  }

  // Implementasi login (jika belum ada) contoh pengembalian Map token+user
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(Endpoint.login);

    final res = await http.post(
      url,
      headers: {"Accept": "application/json"},
      body: {"email": email, "password": password},
    );

    final data = json.decode(res.body);

    if (res.statusCode == 200) {
      String? token;
      if (data['token'] != null)
        token = data['token'];
      else if (data['access_token'] != null)
        token = data['access_token'];
      else if (data['data'] != null && data['data']['token'] != null)
        token = data['data']['token'];

      Map<String, dynamic> userJson = {};
      if (data['data'] != null && data['data'] is Map<String, dynamic>) {
        userJson = Map<String, dynamic>.from(data['data']);
      } else if (data['user'] != null) {
        userJson = Map<String, dynamic>.from(data['user']);
      }

      final user = UserModel.fromJson(userJson);
      return {'token': token ?? '', 'user': user};
    }

    throw Exception(data['message'] ?? 'Login gagal');
  }
}
