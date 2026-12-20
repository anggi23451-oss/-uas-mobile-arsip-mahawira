import 'package:flutter/foundation.dart';
import '../models/member.dart';
import '../services/member_service.dart';

class MemberProvider extends ChangeNotifier {
  final MemberService _service = MemberService();
  List<Member> _members = [];
  bool isLoading = false;
  String? errorMessage;
  String searchQuery = '';

  List<Member> get members {
    final q = searchQuery.toLowerCase().trim();
    if (q.isEmpty) return _members;
    return _members.where((m) =>
      m.fullName.toLowerCase().contains(q) ||
      m.nrp.toLowerCase().contains(q) ||
      m.nim.toLowerCase().contains(q) ||
      m.studyProgram.toLowerCase().contains(q)
    ).toList();
  }

  int get totalMembers => _members.length;
  int get activeMembers => _members.where((m) => m.status == 'Aktif').length;

  Future<void> loadMembers() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      _members = await _service.getAll();
    } catch (e) {
      errorMessage = 'Data anggota gagal dimuat. Coba muat ulang.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setSearch(String value) {
    searchQuery = value;
    notifyListeners();
  }

  Future<void> addMember(Member member) async {
    await _service.insert(member);
    await loadMembers();
  }

  Future<void> editMember(Member member) async {
    await _service.update(member);
    await loadMembers();
  }

  Future<void> removeMember(int id) async {
    await _service.delete(id);
    await loadMembers();
  }
}
