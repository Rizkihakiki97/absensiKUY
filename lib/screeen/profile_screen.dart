import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.user;

    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 12),

          CircleAvatar(
            radius: 48,
            backgroundColor: Colors.grey,
            backgroundImage: user?.avatarUrl != null
                ? NetworkImage(user!.avatarUrl!)
                : null,
            child: user?.avatarUrl == null
                ? const Icon(Icons.person, size: 48)
                : null,
          ),

          const SizedBox(height: 8),
          Text(
            user?.name ?? '-',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(
            user?.phone ?? '-',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 16),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ListTile(
                  title: const Text('Ubah Profil'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EditProfileScreen(),
                    ),
                  ),
                ),
                ListTile(
                  title: const Text('Ubah Kata Sandi'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),
                ListTile(
                  title: const Text('Kontak'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {},
                ),

                const SizedBox(height: 24),

                /// ==== PERBAIKAN LOGOUT DI SINI ====
                ElevatedButton(
                  onPressed: () {
                    context.read<AuthProvider>().logout();

                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                      (route) => false,
                    );
                  },
                  child: const Text('Logout'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
