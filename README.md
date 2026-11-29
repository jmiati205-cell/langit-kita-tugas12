# Langit Kita — Aplikasi Cuaca (UTS Pemrograman Mobile 2026/2027)

Aplikasi Flutter portal mahasiswa dengan tema cuaca pink soft.

## Cara menjalankan
1. `flutter pub get`
2. Taruh **foto asli** di `assets/images/foto_profil.jpg`
3. Edit data diri di `lib/data/user_data.dart`
4. `flutter run`

## Tema warna
Primary `#E0669A` · Secondary `#A23E6E` · Accent `#FFC857` · Font Poppins (google_fonts)

## Struktur
- `lib/core/theme.dart` — warna, gradien, gaya kartu, tema
- `lib/data/` — data diri & data dummy
- `lib/widgets/` — widget bersama (header, kartu, pill, logo, dll.)
- `lib/screens/` — splash, login, shell, beranda, aktivitas, pesan, chat, profil, about, notifikasi, semua menu
- `lib/screens/menu/` — 8 menu cuaca: Kota, Suhu, Panduan, Artikel, Prakiraan, Pengingat, Riwayat, Peringatan (+ halaman detail)
