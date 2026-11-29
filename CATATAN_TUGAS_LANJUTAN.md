# Catatan Tugas Lanjutan UTS — Langit Kita

Aplikasi: Langit Kita (Flutter) • Mata Kuliah Pemrograman Mobile • Dosen: Hermanto, S.Kom, M.Kom

## 3 menu yang dihidupkan
| No | Menu di soal | Menu di aplikasi | Teknik | File |
|---|---|---|---|---|
| 1 | Tugas | **Pengingat** | Checkbox + `setState` untuk tandai selesai / belum (plus bar progres) | `lib/screens/menu/pengingat_page.dart` |
| 2 | Buku / Jurnal | **Artikel** | Pencarian + filter kategori yang bekerja bersamaan | `lib/screens/menu/artikel_page.dart` |
| 3 | Jadwal / Nilai | **Suhu** | Grafik batang (8 kota) dengan pilihan Suhu / Kelembapan | `lib/screens/menu/suhu_page.dart` |

## Tema warna (HEX)
| Peran | HEX |
|---|---|
| Primary | #E0669A |
| Secondary | #A23E6E |
| Accent | #FFC857 |
| Background | #FFF5F8 |
| Border kartu | #F7DCE6 |
| Teks utama | #3D1F2E |
| Teks lembut | #9A7A89 |
| Gradien header | #D9578C → #F29DBB |
| Warna grafik (panas / hangat / sejuk) | #D92D20 / #D99A00 / #0284C7 |

## Font
Poppins (paket `google_fonts` ^6.2.1), diatur di `lib/core/theme.dart`.

## Perintah Git
```
git add .
git commit -m "Tugas lanjutan: checkbox Pengingat, pencarian+filter Artikel, grafik Suhu"
git push
```
