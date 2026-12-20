import 'package:crypto/crypto.dart';
import 'dart:convert';
import '../models/app_user.dart';
import 'database_service.dart';

class AuthService {
  String _hash(String password) => sha256.convert(utf8.encode(password)).toString();

  Future<AppUser?> login(String email, String password) async {
    final db = await DatabaseService.instance.database;
    final rows = await db.query(
      'users',
      where: 'email = ? AND password_hash = ?',
      whereArgs: [email.trim().toLowerCase(), _hash(password)],
      limit: 1,
    );
    return rows.isEmpty ? null : AppUser.fromMap(rows.first);
  }

  Future<void> register(String name, String email, String password) async {
    final db = await DatabaseService.instance.database;
    await db.insert('users', {
      'name': name.trim(),
      'email': email.trim().toLowerCase(),
      'password_hash': _hash(password),
    });
  }
}
