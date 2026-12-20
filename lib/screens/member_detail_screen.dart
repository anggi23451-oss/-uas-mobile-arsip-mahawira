import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../models/member.dart';
import '../providers/member_provider.dart';
import 'member_form_screen.dart';

class MemberDetailScreen extends StatelessWidget {
  final Member member;
  const MemberDetailScreen({super.key, required this.member});

  Future<void> _delete(BuildContext context) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus data anggota?'),
        content: Text('Data ${member.fullName} akan dihapus dari arsip. Tindakan ini tidak dapat dibatalkan.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yes == true && context.mounted) {
      await context.read<MemberProvider>().removeMember(member.id!);
      if (context.mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Detail Anggota'),
      actions: [
        IconButton(
          tooltip: 'Ubah',
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MemberFormScreen(member: member))),
          icon: const Icon(Icons.edit_outlined),
        ),
        IconButton(tooltip: 'Hapus', onPressed: () => _delete(context), icon: const Icon(Icons.delete_outline)),
      ],
    ),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(color: AppColors.army, borderRadius: BorderRadius.circular(20)),
          child: Column(children: [
            const CircleAvatar(radius: 34, backgroundColor: Colors.white, child: Icon(Icons.person, size: 38, color: AppColors.army)),
            const SizedBox(height: 12),
            Text(member.fullName, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text('NRP ${member.nrp}', style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 10),
            Chip(label: Text(member.status), backgroundColor: Colors.white, side: BorderSide.none),
          ]),
        ),
        const SizedBox(height: 20),
        const Text('INFORMASI BIODATA', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.purple)),
        const SizedBox(height: 10),
        _InfoTile(label: 'NIM', value: member.nim),
        _InfoTile(label: 'Program studi', value: member.studyProgram),
        _InfoTile(label: 'Angkatan', value: member.generation),
        _InfoTile(label: 'Nomor HP', value: member.phone),
        _InfoTile(label: 'Alamat', value: member.address),
        _InfoTile(label: 'Tanggal bergabung', value: member.joinDate),
        _InfoTile(label: 'Keterangan', value: member.notes.isEmpty ? '-' : member.notes),
      ],
    ),
  );
}

class _InfoTile extends StatelessWidget {
  final String label, value;
  const _InfoTile({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(13)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
      const SizedBox(height: 4),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
    ]),
  );
}
