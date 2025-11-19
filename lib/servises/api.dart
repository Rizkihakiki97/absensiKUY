import 'dart:convert';
import 'dart:developer';

import 'package:absenkuy/constant/endpoint.dart';
import 'package:absenkuy/models/absenHistory.dart';
import 'package:absenkuy/models/checkin.dart';
import 'package:absenkuy/models/checkout.dart';
import 'package:absenkuy/models/history_today_model.dart';
import 'package:absenkuy/models/register_model.dart';
import 'package:absenkuy/models/statistik.dart';
import 'package:absenkuy/models/user_model.dart';
import 'package:absenkuy/preference/preferences_handler.dart';
import 'package:http/http.dart' as http;

class AuthAPI {
  static Future<RegisterResponse> registerV2({
    required String name,
    required String email,
    required String password,
    required String? jenisKelamin,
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

    print("REGISTER RESPONSE: ${response.body}");

    final jsonData = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return RegisterResponse.fromJson(jsonData);
    } else {
      throw Exception(jsonData["message"]);
    }
  }

  static Future<RegisterResponse> loginUser({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse(Endpoint.login);

    final response = await http.post(
      url,
      headers: {"Accept": "application/json"},
      body: {"email": email, "password": password},
    );

    log("LOGIN RESPONSE: ${response.body}");

    final jsonRes = json.decode(response.body);

    if (response.statusCode == 200) {
      return RegisterResponse.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"] ?? "Login gagal");
    }
  }

  static Future<UserModel> getProfile() async {
    final token = await PreferenceHandler.getToken();
    final url = Uri.parse(Endpoint.profile);

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token"},
    );

    final jsonRes = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonRes["data"]);
    } else {
      throw Exception("Gagal mengambil profile");
    }
  }

  static Future<Checkin> checkIn({
    required String attendanceDate,
    required String checkInTime,
    required double checkInLat,
    required double checkInLng,
    required String checkInAddress,
    required String status,
  }) async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.checkin);

    final response = await http.post(
      url,
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
      body: {
        "attendance_date": attendanceDate,
        "check_in": checkInTime,
        "check_in_lat": checkInLat.toString(),
        "check_in_lng": checkInLng.toString(),
        "check_in_address": checkInAddress,
        "status": status,
      },
    );

    log("CHECKIN RESPONSE: ${response.body}");

    final jsonRes = json.decode(response.body);

    if (response.statusCode == 200) {
      return Checkin.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"]);
    }
  }

  static Future<CheckOut> checkOut({
    required String attendanceDate,
    required String checkOutTime,
    required double checkOutLat,
    required double checkOutLng,
    required String checkOutAddress,
    required String status,
  }) async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ditemukan");

    final url = Uri.parse(Endpoint.checkout);

    final response = await http.post(
      url,
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
      body: {
        "attendance_date": attendanceDate,
        "check_out": checkOutTime,
        "check_out_lat": checkOutLat.toString(),
        "check_out_lng": checkOutLng.toString(),
        "check_out_address": checkOutAddress,
        "status": status,
      },
    );

    log("CHECKOUT RESPONSE: ${response.body}");

    final jsonRes = json.decode(response.body);

    if (response.statusCode == 200) {
      return CheckOut.fromJson(jsonRes);
    } else {
      throw Exception(jsonRes["message"]);
    }
  }

  static Future<HistoryToday> getHistoryToday() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ada");

    final url = Uri.parse(Endpoint.historyToday);

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    log("TODAY HISTORY RESPONSE: ${response.body}");

    final jsonRes = json.decode(response.body);

    if (response.statusCode == 200) {
      return HistoryToday.fromJson(jsonRes);
    } else {
      throw Exception("Gagal mengambil data today");
    }
  }

  static Future<Statistic> getStatistic() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ada");

    final url = Uri.parse(Endpoint.statistic);

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    log("STATISTIC RESPONSE: ${response.body}");

    final jsonRes = json.decode(response.body);

    if (response.statusCode == 200) {
      return Statistic.fromJson(jsonRes);
    } else {
      throw Exception("Gagal mengambil statistik");
    }
  }

  // ===========================
  // HISTORY ABSEN
  // ===========================
  static Future<HistoryAbsen> getHistoryAbsen() async {
    final token = await PreferenceHandler.getToken();
    if (token == null) throw Exception("Token tidak ada");

    final url = Uri.parse(Endpoint.historyAbsen);

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token", "Accept": "application/json"},
    );

    log("ABSEN HISTORY RESPONSE: ${response.body}");

    final jsonRes = json.decode(response.body);

    if (response.statusCode == 200) {
      return HistoryAbsen.fromJson(jsonRes);
    } else {
      throw Exception("Gagal mengambil history absen");
    }
  }
}
