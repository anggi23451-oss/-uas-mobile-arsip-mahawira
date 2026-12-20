import 'package:flutter/foundation.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service = AuthService();
  AppUser? currentUser;
  bool isRestoring = true;
  bool isLoading = false;
  String? errorMessage;

  bool get isLoggedIn => currentUser != null;

  Future<void> restoreSession() async {
    // Sesi lokal sengaja tidak disimpan otomatis. Pengguna login kembali saat aplikasi dibuka.
    isRestoring = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      currentUser = await _service.login(email, password);
      if (currentUser == null) errorMessage = 'Email atau kata sandi tidak sesuai.';
      return currentUser != null;
    } catch (e) {
      errorMessage = 'Login gagal. Periksa kembali data dan coba lagi.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String name, String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      await _service.register(name, email, password);
      currentUser = await _service.login(email, password);
      return currentUser != null;
    } catch (e) {
      errorMessage = e.toString().contains('UNIQUE')
          ? 'Email sudah terdaftar.'
          : 'Registrasi gagal. Silakan coba lagi.';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    currentUser = null;
    errorMessage = null;
    notifyListeners();
  }
}
