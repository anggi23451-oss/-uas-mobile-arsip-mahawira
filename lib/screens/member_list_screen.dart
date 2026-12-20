import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../models/member.dart';
import '../providers/member_provider.dart';
import 'member_form_screen.dart';
import 'member_detail_screen.dart';

class MemberListScreen extends StatelessWidget {
  const MemberListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MemberProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Arsip Biodata Anggota')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MemberFormScreen())),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Anggota'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: TextField(
              onChanged: provider.setSearch,
              decoration: const InputDecoration(
                hintText: 'Cari nama, NRP, NIM, atau prodi...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.errorMessage != null
                ? _MessageState(message: provider.errorMessage!, action: () => context.read<MemberProvider>().loadMembers())
                : provider.members.isEmpty
                  ? const _EmptyState()
                  : RefreshIndicator(
                      onRefresh: () => context.read<MemberProvider>().loadMembers(),
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
                        itemCount: provider.members.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 9),
                        itemBuilder: (context, index) => _MemberTile(member: provider.members[index]),
                      ),
                    ),
          ),
        ],
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  final Member member;
  const _MemberTile({required this.member});

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: const BorderSide(color: Color(0xFFE5E8E2))),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      leading: CircleAvatar(
        backgroundColor: AppColors.army,
        child: Text(member.fullName.isNotEmpty ? member.fullName[0].toUpperCase() : '?', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      title: Text(member.fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('NRP: ${member.nrp}\\n${member.studyProgram} · ${member.generation}', style: const TextStyle(fontSize: 11, height: 1.5)),
      isThreeLine: true,
      trailing: const Icon(Icons.chevron_right, color: AppColors.purple),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MemberDetailScreen(member: member))),
    ),
  );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(30),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.folder_open_outlined, size: 65, color: Colors.grey.shade400),
        const SizedBox(height: 12),
        const Text('Belum ada data anggota', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        const SizedBox(height: 5),
        Text('Tekan tombol Tambah Anggota untuk mengisi arsip.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600)),
      ]),
    ),
  );
}

class _MessageState extends StatelessWidget {
  final String message;
  final VoidCallback action;
  const _MessageState({required this.message, required this.action});
  @override
  Widget build(BuildContext context) => Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    Text(message),
    const SizedBox(height: 10),
    OutlinedButton(onPressed: action, child: const Text('Coba lagi')),
  ]));
}
