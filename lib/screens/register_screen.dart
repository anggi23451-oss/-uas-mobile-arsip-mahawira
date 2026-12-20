import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../main.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _key = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose(); _email.dispose(); _password.dispose(); _confirm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Registrasi Akun')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _key,
              child: Column(
                children: [
                  const Icon(Icons.person_add_alt_1, size: 58, color: AppColors.purple),
                  const SizedBox(height: 14),
                  const Text('Buat Akun Pengelola', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Nama lengkap', prefixIcon: Icon(Icons.person_outline)), validator: (v) => v == null || v.trim().length < 3 ? 'Nama minimal 3 karakter.' : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _email, keyboardType: TextInputType.emailAddress, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), validator: (v) => v == null || !v.contains('@') ? 'Email tidak valid.' : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _password, obscureText: true, decoration: const InputDecoration(labelText: 'Kata sandi', prefixIcon: Icon(Icons.lock_outline)), validator: (v) => v == null || v.length < 6 ? 'Minimal 6 karakter.' : null),
                  const SizedBox(height: 12),
                  TextFormField(controller: _confirm, obscureText: true, decoration: const InputDecoration(labelText: 'Ulangi kata sandi', prefixIcon: Icon(Icons.lock_reset)), validator: (v) => v != _password.text ? 'Konfirmasi kata sandi tidak sama.' : null),
                  if (auth.errorMessage != null) Padding(padding: const EdgeInsets.only(top: 10), child: Text(auth.errorMessage!, style: const TextStyle(color: Colors.red))),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: auth.isLoading ? null : () async {
                      if (!_key.currentState!.validate()) return;
                      final ok = await context.read<AuthProvider>().register(_name.text, _email.text, _password.text);
                      if (ok && context.mounted) Navigator.pop(context);
                    },
                    child: auth.isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('DAFTAR'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
