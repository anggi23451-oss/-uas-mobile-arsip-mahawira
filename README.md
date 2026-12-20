# Arsip Mahawira

Aplikasi mobile Flutter untuk mengelola arsip biodata anggota Resimen Mahasiswa Batalyon 002/Mahawira UIN Sultan Thaha Saifuddin Jambi.

## Fitur
- Login, registrasi akun, dan logout.
- Dashboard ringkasan total anggota dan anggota aktif.
- CRUD biodata anggota (tambah, lihat, ubah, hapus).
- Konfirmasi sebelum menghapus data.
- Pencarian nama, NRP, NIM, dan program studi.
- Validasi input.
- Penyimpanan permanen lokal menggunakan SQLite.
- State management Provider.
- Tampilan loading, empty state, dan error state.

## Teknologi
- Flutter 3.x dan Dart 3.x
- Material 3
- Provider
- SQLite (sqflite)
- crypto (hash SHA-256 untuk kata sandi)

## Cara menjalankan di Windows
1. Ekstrak folder proyek.
2. Buka folder `arsip_mahawira` di VS Code.
3. Pastikan Flutter SDK dan Android Studio sudah terpasang.
4. Buka Terminal VS Code dan jalankan:
   ```bash
   flutter create . --platforms=android
   flutter pub get
   flutter run
   ```
   Perintah `flutter create` membuat folder platform Android yang diperlukan. Jalankan sekali saja.
5. Pilih emulator Android atau sambungkan HP dengan USB debugging aktif.

## Cara menggunakan
1. Pada halaman login, pilih **Belum punya akun? Daftar di sini**.
2. Buat akun pengelola menggunakan nama, email, dan kata sandi minimal 6 karakter.
3. Setelah registrasi, masuk menggunakan email dan kata sandi tersebut.
4. Buka **Data Biodata Anggota** untuk menambah dan mengelola arsip.

## Catatan autentikasi
Versi awal ini memakai autentikasi lokal SQLite agar dapat dijalankan tanpa konfigurasi Firebase. Akun tersimpan pada perangkat yang sama. Ini bukan Firebase Authentication dan belum menyediakan sinkronisasi antarperangkat. Untuk produksi/akses banyak perangkat, autentikasi dan database perlu dipindahkan ke backend terkelola.

## Struktur folder
```text
lib/
  main.dart
  models/
    app_user.dart
    member.dart
  providers/
    auth_provider.dart
    member_provider.dart
  screens/
    login_screen.dart
    register_screen.dart
    dashboard_screen.dart
    member_list_screen.dart
    member_form_screen.dart
    member_detail_screen.dart
    profile_screen.dart
  services/
    auth_service.dart
    database_service.dart
    member_service.dart
  widgets/
    section_title.dart
test/
  widget_test.dart
```

## Pengujian
Jalankan:
```bash
flutter analyze
flutter test
```

## Build APK release
```bash
flutter build apk --release
```
Hasil:
`build/app/outputs/flutter-apk/app-release.apk`

Sesuai instruksi UAS, ubah nama file APK menjadi:
`ArsipMahawira_<NIM>_v1.0.0.apk`

## Catatan tugas
Kode ini merupakan kerangka awal yang perlu dipelajari, diuji, dan dikembangkan sendiri. Catat penggunaan AI di laporan sesuai instruksi dosen. Tambahkan minimal 5 screenshot aplikasi ke folder `screenshots/`, README, identitas mahasiswa, tautan GitHub, APK, dan video penjelasan.
