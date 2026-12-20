import 'package:flutter_test/flutter_test.dart';
import 'package:arsip_mahawira/models/member.dart';

void main() {
  test('Member dapat dikonversi ke map dan kembali', () {
    const member = Member(
      id: 1,
      fullName: 'Anggota Uji',
      nrp: 'MW-001',
      nim: '123456',
      studyProgram: 'Sistem Informasi',
      generation: '2024',
      phone: '08123456789',
      address: 'Jambi',
      status: 'Aktif',
      joinDate: '01-01-2024',
      notes: 'Data pengujian',
    );
    final restored = Member.fromMap(member.toMap());
    expect(restored.fullName, 'Anggota Uji');
    expect(restored.nrp, 'MW-001');
    expect(restored.status, 'Aktif');
  });
}
