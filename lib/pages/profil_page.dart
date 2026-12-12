import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorit_provider.dart';
import '../providers/settings_provider.dart';
import '../services/auth_service.dart';
import '../theme/app_theme.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  Future<void> _keluar(BuildContext context) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Kamu perlu masuk lagi untuk membuka aplikasi.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    // Setelah signOut, AuthGate otomatis kembali ke halaman Login.
    if (yakin == true) await AuthService().logout();
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final temaGelap = context.watch<SettingsProvider>().temaGelap;
    final jumlahFavorit = context.watch<FavoritProvider>().items.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.email ?? '-',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '$jumlahFavorit satwa favorit',
                          style: const TextStyle(color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Tema gelap'),
                  subtitle: const Text('Tersimpan walau aplikasi ditutup'),
                  value: temaGelap,
                  onChanged: (nilai) =>
                      context.read<SettingsProvider>().ubahTemaGelap(nilai),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout, color: Color(0xFFB3261E)),
                  title: const Text(
                    'Keluar',
                    style: TextStyle(color: Color(0xFFB3261E)),
                  ),
                  onTap: () => _keluar(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
