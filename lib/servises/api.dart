import 'dart:convert';
import 'dart:developer';
import 'dart:math';
import 'dart:io';

import 'package:absenkuy/constant/endpoint.dart';
import 'package:absenkuy/models/absenHistory.dart';
import 'package:absenkuy/models/checkin.dart';
import 'package:absenkuy/models/checkout.dart';
import 'package:absenkuy/models/deleted_history.dart';
import 'package:absenkuy/models/history_today_model.dart';
import 'package:absenkuy/models/register_model.dart';
import 'package:absenkuy/models/statistik.dart';
import 'package:absenkuy/models/user_model.dart';
import 'package:absenkuy/preference/preferences_handler.dart';
import 'package:http/http.dart' as http;

class AuthAPI {

  static String generateToken(String prefix) {
    const chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    final rand = Random();
    return "$prefix-${DateTime.now().millisecondsSinceEpoch}-"
        "${List.generate(12, (_) => chars[rand.nextInt(chars.length)]).join()}";
  }

  static Future<RegisterResponse> registerUser({
    required String name,
    required String email,
    required String password,
    required String? jenisKelamin,
    required int batchId,
    required int trainingId,
  }) async {
    final url = Uri.parse(Endpoint.register);
    http.Response response;

    try {
      response = await http
          .post(
            url,
            headers: {"Accept": "application/json"},
            body: {
              "name": name,
              "email": email,
              "password": password,
              "jenis_kelamin": jenisKelamin,
              "batch_id": batchId.toString(),
              "training_id": trainingId.toString(),
            },
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal register: $e");
    }

    final jsonData = _safeDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return RegisterResponse.fromJson(jsonData);
    } else {
      throw Exception(jsonData["message"] ?? "Register gagal");
    }
  }

  // ================================================================
  // LOGIN
  // ================================================================
  static Future<RegisterResponse> loginUser({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(Endpoint.login);
    http.Response response;

    try {
      response = await http
          .post(
            url,
            headers: {"Accept": "application/json"},
            body: {"email": email, "password": password},
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal login: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return RegisterResponse.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"] ?? "Login gagal");
    }
  }

  // ================================================================
  // GET PROFILE
  // ================================================================
  static Future<UserModel> getProfile() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.profile);
    http.Response response;

    try {
      response = await http
          .get(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal mendapatkan profile: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonRes["data"]);
    } else {
      throw Exception("Gagal mengambil profile");
    }
  }

  // ================================================================
  // CHECK-IN
  // ================================================================
  static Future<Checkin> checkIn({
    required String attendanceDate,
    required String checkInTime,
    required double checkInLat,
    required double checkInLng,
    required String checkInAddress,
    required String status,
    String? alasanIzin,
  }) async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.checkin);
    final tokenCheckin = generateToken("CHKIN");

    final body = {
      "attendance_date": attendanceDate,
      "check_in": checkInTime,
      "check_in_lat": checkInLat.toString(),
      "check_in_lng": checkInLng.toString(),
      "check_in_address": checkInAddress,
      "status": status,
      "token": tokenCheckin,
    };

    if (status == "izin") {
      body["alasan_izin"] = alasanIzin ?? "";
    }

    http.Response response;

    try {
      response = await http
          .post(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
            body: body,
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal check-in: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Checkin.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"] ?? "Check-in gagal");
    }
  }

  // ================================================================
  // CHECK-OUT
  // ================================================================
  static Future<CheckOut> checkOut({
    required String attendanceDate,
    required String checkOutTime,
    required double checkOutLat,
    required double checkOutLng,
    required String checkOutAddress,
    required String status,
    String? alasanIzin,
  }) async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.checkout);
    final tokenCheckout = generateToken("CHKOUT");

    final body = {
      "attendance_date": attendanceDate,
      "check_out": checkOutTime,
      "check_out_lat": checkOutLat.toString(),
      "check_out_lng": checkOutLng.toString(),
      "check_out_address": checkOutAddress,
      "status": status,
      "token": tokenCheckout,
    };

    if (status == "izin") {
      body["alasan_izin"] = alasanIzin ?? "";
    }

    http.Response response;

    try {
      response = await http
          .post(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
            body: body,
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal check-out: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return CheckOut.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"] ?? "Check-out gagal");
    }
  }

  // ================================================================
  // TODAY HISTORY
  // ================================================================
  static Future<HistoryToday> getHistoryToday() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.historyToday);
    http.Response response;

    try {
      response = await http
          .get(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal mengambil data history today: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return HistoryToday.fromJson(jsonRes);
    } else {
      throw Exception("Gagal mengambil history today");
    }
  }

  // ================================================================
  // STATISTIK
  // ================================================================
  static Future<Statistic> getStatistic() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.statistic);
    http.Response response;

    try {
      response = await http
          .get(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal mengambil statistik: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return Statistic.fromJson(jsonRes);
    } else {
      throw Exception("Gagal mengambil statistik");
    }
  }

  // ================================================================
  // HISTORY ABSEN
  // ================================================================
  static Future<HistoryAbsen> getHistoryAbsen() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.historyAbsen);
    http.Response response;

    try {
      response = await http
          .get(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal mengambil history absen: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return HistoryAbsen.fromJson(jsonRes);
    } else {
      throw Exception("Gagal mengambil history absen");
    }
  }

  // ================================================================
  // UPDATE PROFILE
  // ================================================================
  static Future<RegisterResponse> updateProfile({
    required String nama,
    required String token,
  }) async {
    final url = Uri.parse(Endpoint.profile);
    http.Response response;

    try {
      response = await http
          .put(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
            body: {"name": nama},
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal update profile: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return RegisterResponse.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"] ?? "Update profile gagal");
    }
  }

  // ================================================================
  // DELETE HISTORY
  // ================================================================
  static Future<DeleteHistoryModel> deleteHistory({required String id}) async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse("${Endpoint.deleteAbsen}/$id");
    http.Response response;

    try {
      response = await http
          .delete(
            url,
            headers: {
              "Authorization": "Bearer $token",
              "Accept": "application/json",
            },
          )
          .timeout(const Duration(seconds: 20));
    } catch (e) {
      throw Exception("Gagal delete history: $e");
    }

    final jsonRes = _safeDecode(response.body);

    if (response.statusCode == 200) {
      return DeleteHistoryModel.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"] ?? "Gagal delete history");
    }
  }

  // ================================================================
  // SAFE JSON DECODER
  // ================================================================
  static Map<String, dynamic> _safeDecode(String body) {
    try {
      return jsonDecode(body);
    } catch (_) {
      return {"raw": body};
    }
  }
}
