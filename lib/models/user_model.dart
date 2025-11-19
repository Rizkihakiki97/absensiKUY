class UserModel {
  final int id;
  final String name;
  final String email;
  final String jenisKelamin;
  final int batchId;
  final int trainingId;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.jenisKelamin,
    required this.batchId,
    required this.trainingId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      jenisKelamin: json["jenis_kelamin"] ?? "",
      batchId: int.parse(json["batch_id"].toString()),
      trainingId: int.parse(json["training_id"].toString()),
    );
  }
}
