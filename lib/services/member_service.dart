import '../models/member.dart';
import 'database_service.dart';

class MemberService {
  Future<List<Member>> getAll() async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query('members', orderBy: 'full_name COLLATE NOCASE ASC');
    return rows.map(Member.fromMap).toList();
  }

  Future<int> insert(Member member) async {
    final db = await DatabaseService.instance.database;
    return db.insert('members', member.toMap()..remove('id'));
  }

  Future<int> update(Member member) async {
    final db = await DatabaseService.instance.database;
    return db.update('members', member.toMap()..remove('id'),
        where: 'id = ?', whereArgs: [member.id]);
  }

  Future<int> delete(int id) async {
    final db = await DatabaseService.instance.database;
    return db.delete('members', where: 'id = ?', whereArgs: [id]);
  }
}
