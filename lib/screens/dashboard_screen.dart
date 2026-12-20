import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../providers/auth_provider.dart';
import '../providers/member_provider.dart';
import '../widgets/section_title.dart';
import 'member_list_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final data = context.watch<MemberProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arsip Mahawira', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Profil',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<MemberProvider>().loadMembers(),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.armyDark, AppColors.army, AppColors.purple]),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('RESIMEN MAHASISWA', style: TextStyle(color: Colors.white70, letterSpacing: 1.3, fontSize: 11)),
                  const SizedBox(height: 8),
                  const Text('BATALYON 002\\nMAHAWIRA', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800, height: 1.2)),
                  const SizedBox(height: 10),
                  const Text('UIN Sultan Thaha Saifuddin Jambi', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 20),
                  Text('Selamat datang, ${user?.name ?? 'Pengelola'}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SectionTitle(title: 'Ringkasan Arsip', subtitle: 'Informasi data anggota yang tersimpan'),
            const SizedBox(height: 13),
            Row(
              children: [
                Expanded(child: _StatCard(title: 'Total Anggota', value: '${data.totalMembers}', icon: Icons.groups_2_outlined, color: AppColors.army)),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(title: 'Anggota Aktif', value: '${data.activeMembers}', icon: Icons.verified_user_outlined, color: AppColors.purple)),
              ],
            ),
            const SizedBox(height: 24),
            const SectionTitle(title: 'Menu Utama', subtitle: 'Pilih menu untuk mengelola arsip'),
            const SizedBox(height: 13),
            _MenuTile(
              icon: Icons.folder_shared_outlined,
              title: 'Data Biodata Anggota',
              subtitle: 'Lihat, tambah, ubah, dan hapus arsip anggota',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MemberListScreen())),
            ),
            const SizedBox(height: 10),
            _MenuTile(
              icon: Icons.person_outline,
              title: 'Profil Pengelola',
              subtitle: 'Informasi akun yang sedang digunakan',
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
            ),
            if (data.errorMessage != null)
              Padding(padding: const EdgeInsets.only(top: 12), child: Text(data.errorMessage!, style: const TextStyle(color: Colors.red))),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  final Color color;
  const _StatCard({required this.title, required this.value, required this.icon, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE5E8E2))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
     CircleAvatar(
  backgroundColor: color.withValues(alpha: 0.12),
  child: Icon(icon, color: color),
),
      const SizedBox(height: 13),
      Text(value, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
      Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
    ]),
  );
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const _MenuTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE5E8E2))),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      leading: CircleAvatar(backgroundColor: AppColors.lavender, child: Icon(icon, color: AppColors.purple)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 11)),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );
}
