class UserModel {
  final String name;
  final String email;
  final String password;
  final String jenisKelamin; // L / P
  final String? profilePhoto; // boleh kosong
  final int batchId;
  final int trainingId;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.jenisKelamin,
    this.profilePhoto,
    required this.batchId,
    required this.trainingId,
  });

  // Convert JSON ke Model
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      email: json['email'],
      password: json['password'],
      jenisKelamin: json['jenis_kelamin'],
      profilePhoto: json['profile_photo'],
      batchId: json['batch_id'],
      trainingId: json['training_id'],
    );
  }

  // Convert Model ke JSON
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "email": email,
      "password": password,
      "jenis_kelamin": jenisKelamin,
      "profile_photo": profilePhoto,
      "batch_id": batchId,
      "training_id": trainingId,
    };
  }
}
