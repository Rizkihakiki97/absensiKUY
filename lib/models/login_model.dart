// To parse this JSON data, do
//
//     final loginScreen = loginScreenFromJson(jsonString);

import 'dart:convert';

LoginScreen loginScreenFromJson(String str) =>
    LoginScreen.fromJson(json.decode(str));

String loginScreenToJson(LoginScreen data) => json.encode(data.toJson());

class LoginScreen {
  String? email;
  String? password;

  LoginScreen({this.email, this.password});

  factory LoginScreen.fromJson(Map<String, dynamic> json) =>
      LoginScreen(email: json["email"], password: json["password"]);

  Map<String, dynamic> toJson() => {"email": email, "password": password};
}
