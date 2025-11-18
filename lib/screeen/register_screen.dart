import 'package:flutter/material.dart';

import '../servises/api.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();

  String gender = "L"; // default
  bool loading = false;

  // Dropdown Batch & Training
  int? selectedBatch;
  int? selectedTraining;

  // Contoh data (bisa diganti API GET)
  final List<Map<String, dynamic>> batchList = [
    {"id": 1, "label": "Batch 1"},
    {"id": 2, "label": "Batch 2"},
    {"id": 3, "label": "Batch 3"},
    {"id": 3, "label": "Batch 4"},
  ];

  final List<Map<String, dynamic>> trainingList = [
    {"id": 1, "label": "Web developer"},
    {"id": 2, "label": "Teknik komputer"},
    {"id": 3, "label": "Jaringan komputer"},
    {"id": 3, "label": "Mobile app developer"},
  ];

  Future<void> doRegister() async {
    if (name.text.isEmpty ||
        email.text.isEmpty ||
        pass.text.isEmpty ||
        selectedBatch == null ||
        selectedTraining == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field wajib diisi")));
      return;
    }

    setState(() => loading = true);

    try {
      final res = await AuthAPI.registerV2(
        name: name.text.trim(),
        email: email.text.trim(),
        password: pass.text.trim(),
        jenisKelamin: gender,
        profilePhoto: "",
        batchId: selectedBatch!,
        trainingId: selectedTraining!,
      );

      if (res == true) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Register berhasil")));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Register gagal")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND GRADIENT
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.7),
                  Colors.grey.shade800,
                  Colors.black.withOpacity(0.7),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 15),

                  // BACK BUTTON + TITLE
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        "Presence App",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(width: 18),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // FORM CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Register Account",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Register Your Account",
                          style: TextStyle(color: Colors.white70, fontSize: 15),
                        ),

                        const SizedBox(height: 25),

                        // ===========================
                        // NAME FIELD
                        // ===========================
                        inputBox(hint: "Nama", controller: name),

                        const SizedBox(height: 15),

                        // ===========================
                        // EMAIL FIELD
                        // ===========================
                        inputBox(hint: "Email", controller: email),

                        const SizedBox(height: 15),

                        // ===========================
                        // DROPDOWN BATCH
                        // ===========================
                        dropdownBox(
                          label: "Pilih Batch",
                          value: selectedBatch,
                          items: batchList,
                          onChanged: (v) {
                            setState(() => selectedBatch = v);
                          },
                        ),

                        const SizedBox(height: 15),

                        // ===========================
                        // DROPDOWN TRAINING
                        // ===========================
                        dropdownBox(
                          label: "Pilih Training",
                          value: selectedTraining,
                          items: trainingList,
                          onChanged: (v) {
                            setState(() => selectedTraining = v);
                          },
                        ),

                        const SizedBox(height: 15),

                        // ===========================
                        // PASSWORD FIELD
                        // ===========================
                        inputBox(
                          hint: "Kata Sandi",
                          controller: pass,
                          isPassword: true,
                        ),

                        const SizedBox(height: 18),

                        // LOGIN BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 46,
                          child: ElevatedButton(
                            onPressed: loading ? null : doRegister,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4D8C57),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: loading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    "Log In",
                                    style: TextStyle(fontSize: 16),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================
  // WIDGET: TEXTFIELD
  // ===============================
  Widget inputBox({
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          suffixIcon: isPassword
              ? const Icon(Icons.visibility_off_outlined)
              : null,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // ===============================
  // WIDGET: DROPDOWN
  // ===============================
  Widget dropdownBox({
    required String label,
    required int? value,
    required List<Map<String, dynamic>> items,
    required Function(int?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: value,
          hint: Text(label),
          isExpanded: true,
          onChanged: onChanged,
          items: items
              .map(
                (item) => DropdownMenuItem<int>(
                  value: item["id"] as int, // <-- FIX WAJIB
                  child: Text(item["label"].toString()),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
