class RegisterResponse {
  final String message;
  final String token;
  final RegisterUser user;

  RegisterResponse({
    required this.message,
    required this.token,
    required this.user,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      message: json["message"] ?? "",
      token: json["data"]["token"] ?? "",
      user: RegisterUser.fromJson(json["data"]["user"]),
    );
  }
}

class RegisterUser {
  final int id;
  final String name;
  final String email;
  final String jenisKelamin;
  final int batchId;
  final int trainingId;

  RegisterUser({
    required this.id,
    required this.name,
    required this.email,
    required this.jenisKelamin,
    required this.batchId,
    required this.trainingId,
  });

  factory RegisterUser.fromJson(Map<String, dynamic> json) {
    return RegisterUser(
      id: json["id"],
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      jenisKelamin: json["jenis_kelamin"] ?? "",
      batchId: int.parse(json["batch_id"].toString()),
      trainingId: int.parse(json["training_id"].toString()),
    );
  }
}
