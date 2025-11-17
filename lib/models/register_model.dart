// To parse this JSON data, do
//
//     final registerScreen = registerScreenFromJson(jsonString);

import 'dart:convert';

RegisterScreen registerScreenFromJson(String str) =>
    RegisterScreen.fromJson(json.decode(str));

String registerScreenToJson(RegisterScreen data) => json.encode(data.toJson());

class RegisterScreen {
  String? message;
  String? exception;
  String? file;
  int? line;
  List<Trace>? trace;

  RegisterScreen({
    this.message,
    this.exception,
    this.file,
    this.line,
    this.trace,
  });

  factory RegisterScreen.fromJson(Map<String, dynamic> json) => RegisterScreen(
    message: json["message"],
    exception: json["exception"],
    file: json["file"],
    line: json["line"],
    trace: json["trace"] == null
        ? []
        : List<Trace>.from(json["trace"]!.map((x) => Trace.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "exception": exception,
    "file": file,
    "line": line,
    "trace": trace == null
        ? []
        : List<dynamic>.from(trace!.map((x) => x.toJson())),
  };
}

class Trace {
  String? file;
  int? line;
  String? function;
  String? traceClass;
  String? type;

  Trace({this.file, this.line, this.function, this.traceClass, this.type});

  factory Trace.fromJson(Map<String, dynamic> json) => Trace(
    file: json["file"],
    line: json["line"],
    function: json["function"],
    traceClass: json["class"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "file": file,
    "line": line,
    "function": function,
    "class": traceClass,
    "type": type,
  };
}
