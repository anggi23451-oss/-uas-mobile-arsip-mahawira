import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../models/member.dart';
import '../providers/member_provider.dart';

class MemberFormScreen extends StatefulWidget {
  final Member? member;
  const MemberFormScreen({super.key, this.member});
  @override
  State<MemberFormScreen> createState() => _MemberFormScreenState();
}

class _MemberFormScreenState extends State<MemberFormScreen> {
  final _key = GlobalKey<FormState>();
  late final TextEditingController _name, _nrp, _nim, _prodi, _generation, _phone, _address, _joinDate, _notes;
  String _status = 'Aktif';
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final m = widget.member;
    _name = TextEditingController(text: m?.fullName ?? '');
    _nrp = TextEditingController(text: m?.nrp ?? '');
    _nim = TextEditingController(text: m?.nim ?? '');
    _prodi = TextEditingController(text: m?.studyProgram ?? '');
    _generation = TextEditingController(text: m?.generation ?? '');
    _phone = TextEditingController(text: m?.phone ?? '');
    _address = TextEditingController(text: m?.address ?? '');
    _joinDate = TextEditingController(text: m?.joinDate ?? '');
    _notes = TextEditingController(text: m?.notes ?? '');
    _status = m?.status ?? 'Aktif';
  }

  @override
  void dispose() {
    for (final c in [_name, _nrp, _nim, _prodi, _generation, _phone, _address, _joinDate, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? value) => value == null || value.trim().isEmpty ? 'Bagian ini wajib diisi.' : null;

  Widget _field(String label, TextEditingController controller, {String? hint, TextInputType? keyboard}) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: TextFormField(
      controller: controller,
      keyboardType: keyboard,
      decoration: InputDecoration(labelText: label, hintText: hint),
      validator: _required,
    ),
  );

  Future<void> _save() async {
    if (!_key.currentState!.validate()) return;
    setState(() => _saving = true);
    final member = Member(
      id: widget.member?.id,
      fullName: _name.text.trim(),
      nrp: _nrp.text.trim(),
      nim: _nim.text.trim(),
      studyProgram: _prodi.text.trim(),
      generation: _generation.text.trim(),
      phone: _phone.text.trim(),
      address: _address.text.trim(),
      status: _status,
      joinDate: _joinDate.text.trim(),
      notes: _notes.text.trim(),
    );
    try {
      if (widget.member == null) {
        await context.read<MemberProvider>().addMember(member);
      } else {
        await context.read<MemberProvider>().editMember(member);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().contains('UNIQUE') ? 'NRP sudah digunakan.' : 'Data gagal disimpan. Periksa kembali.')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.member == null ? 'Tambah Biodata' : 'Ubah Biodata')),
    body: Form(
      key: _key,
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('IDENTITAS ANGGOTA', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.purple)),
          const SizedBox(height: 14),
          _field('Nama lengkap', _name),
          _field('NRP (Nomor Registrasi Pokok)', _nrp),
          _field('NIM', _nim),
          _field('Program studi', _prodi),
          _field('Angkatan / tahun masuk', _generation, hint: 'Contoh: 2024'),
          const SizedBox(height: 5),
          const Text('INFORMASI KEANGGOTAAN', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.purple)),
          const SizedBox(height: 14),
          _field('Nomor HP', _phone, keyboard: TextInputType.phone),
          _field('Alamat', _address),
          _field('Tanggal bergabung', _joinDate, hint: 'Contoh: 12-08-2024'),
          DropdownButtonFormField<String>(
            value: _status,
            decoration: const InputDecoration(labelText: 'Status keanggotaan'),
            items: const [
              DropdownMenuItem(value: 'Aktif', child: Text('Aktif')),
              DropdownMenuItem(value: 'Tidak Aktif', child: Text('Tidak Aktif')),
              DropdownMenuItem(value: 'Alumni', child: Text('Alumni')),
            ],
            onChanged: (v) => setState(() => _status = v ?? 'Aktif'),
          ),
          const SizedBox(height: 13),
          TextFormField(controller: _notes, minLines: 3, maxLines: 5, decoration: const InputDecoration(labelText: 'Keterangan tambahan', alignLabelWithHint: true)),
          const SizedBox(height: 22),
          ElevatedButton(
            onPressed: _saving ? null : _save,
            child: _saving ? const CircularProgressIndicator(color: Colors.white) : const Text('SIMPAN DATA'),
          ),
        ],
      ),
    ),
  );
}
