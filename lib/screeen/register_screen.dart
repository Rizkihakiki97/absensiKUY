import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 51, 51, 51),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 51, 51, 51),
        title: Center(child: const Text('Presence App')),
        // backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.grey.shade900.withOpacity(0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Container(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Register Account',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ), 
                  const SizedBox(height: 12),
                  CustomTextField(hint: 'Nama', controller: _name),
                  const SizedBox(height: 8),
                  CustomTextField(hint: 'No HP', controller: _phone),
                  const SizedBox(height: 8),
                  CustomTextField(hint: 'Email', controller: _email),
                  const SizedBox(height: 8),
                  CustomTextField(
                    hint: 'Kata Sandi',
                    controller: _pass,
                    obscure: true,
                  ),
                  const SizedBox(height: 14),
                  CustomButton(label: 'Log In', onTap: _register),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _register() {
    final auth = context.read<AuthProvider>();
    if (_name.text.isEmpty || _email.text.isEmpty || _pass.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Lengkapi data')));
      return;
    }
    auth.register(
      name: _name.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      password: _pass.text.trim(),
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }
}
