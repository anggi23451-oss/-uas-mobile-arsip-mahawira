import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Pengelola')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 15),
          const CircleAvatar(radius: 45, backgroundColor: AppColors.lavender, child: Icon(Icons.person, size: 50, color: AppColors.purple)),
          const SizedBox(height: 14),
          Text(user?.name ?? '-', textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
          Text(user?.email ?? '-', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 28),
          const ListTile(leading: Icon(Icons.shield_outlined, color: AppColors.army), title: Text('Resimen Mahasiswa'), subtitle: Text('Batalyon 002/Mahawira')),
          const ListTile(leading: Icon(Icons.account_balance_outlined, color: AppColors.army), title: Text('Perguruan Tinggi'), subtitle: Text('UIN Sultan Thaha Saifuddin Jambi')),
          const ListTile(leading: Icon(Icons.storage_outlined, color: AppColors.army), title: Text('Penyimpanan'), subtitle: Text('SQLite lokal pada perangkat')),
          const SizedBox(height: 25),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red, minimumSize: const Size.fromHeight(50)),
            onPressed: () async {
              final yes = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Keluar dari aplikasi?'),
                  content: const Text('Anda perlu login kembali untuk mengakses arsip.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
                    FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Keluar')),
                  ],
                ),
              );
              if (yes == true && context.mounted) {
                context.read<AuthProvider>().logout();
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
            icon: const Icon(Icons.logout),
            label: const Text('LOGOUT'),
          ),
        ],
      ),
    );
  }
}
