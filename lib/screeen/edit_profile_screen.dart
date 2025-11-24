// lib/screeen/edit_profile_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen>
    with SingleTickerProviderStateMixin {
  late TextEditingController _name;
  late TextEditingController _phone;
  late TextEditingController _email;
  bool _loading = true;

  // hanya 1 controller (tidak perlu `late Animation<double> _animation`)
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController();
    _phone = TextEditingController();
    _email = TextEditingController();
    _loadFromPrefs();

    // setup animation controller dengan repeat
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _name.text = prefs.getString("name") ?? "";
    _phone.text = prefs.getString("phone") ?? "";
    _email.text = prefs.getString("email") ?? "";
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", _name.text.trim());
    await prefs.setString("phone", _phone.text.trim());
    await prefs.setString("email", _email.text.trim());

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profile updated')));

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    // AnimatedBuilder menggunakan _controller langsung (aman)
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // value berjalan 0..1
        final t = _controller.value;

        // dua warna yang lembut; gunakan Color.lerp untuk transisi halus
        final colorA = Color.lerp(
          const Color(0xFF6CC6FF),
          const Color(0xFF4CAF50),
          t,
        )!;
        final colorB = Color.lerp(
          const Color(0xFF4CAF50),
          const Color(0xFF6CC6FF),
          t,
        )!;

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [colorA, colorB],
            ),
          ),
          child: child,
        );
      },
      // child akan menjadi Scaffold sehingga build ulang lebih efisien
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Ubah Profile'),
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    const CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.white70,
                      child: Icon(Icons.person, color: Colors.black),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _name,
                      decoration: const InputDecoration(
                        hintText: 'Nama',
                        filled: true,
                        fillColor: Colors.white70,
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _phone,
                      decoration: const InputDecoration(
                        hintText: 'No HP',
                        filled: true,
                        fillColor: Colors.white70,
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _email,
                      decoration: const InputDecoration(
                        hintText: 'Email',
                        filled: true,
                        fillColor: Colors.white70,
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF91ADC8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Save',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
