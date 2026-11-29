import 'package:flutter/material.dart';

const hariList = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];

class AppWarna {
  static const merah = Color(0xFFE11D48);
  static const ungu = Color(0xFF9333EA);
  static const amber = Color(0xFFD97706);
  static const biru = Color(0xFF0284C7);
  static const hijau = Color(0xFF16A34A);
  static const teal = Color(0xFFE0669A);
}

// ───────────────── Kota (+ suhu & riwayat 14 hari) ─────────────────
class Kota {
  final String kode, nama, provinsi, ketinggian, deskripsi, kondisi;
  final int suhu, lembap, cerah, berawan, hujan, badai;
  final Color warna;
  final IconData ikon;
  const Kota({
    required this.kode,
    required this.nama,
    required this.provinsi,
    required this.ketinggian,
    required this.deskripsi,
    required this.kondisi,
    required this.suhu,
    required this.lembap,
    required this.cerah,
    required this.berawan,
    required this.hujan,
    required this.badai,
    required this.warna,
    required this.ikon,
  });
  int get totalHari => cerah + berawan + hujan + badai;
  double get persenCerah => totalHari == 0 ? 0 : cerah / totalHari * 100;
}

const daftarKota = <Kota>[
  Kota(kode: 'PNK', nama: 'Pontianak', provinsi: 'Kalimantan Barat', ketinggian: '1 mdpl',
      deskripsi: 'Kota di garis khatulistiwa dengan udara panas dan lembap. Hujan sering turun pada sore hari.',
      kondisi: 'Cerah Berawan', suhu: 31, lembap: 74, cerah: 6, berawan: 4, hujan: 3, badai: 1,
      warna: Color(0xFFE0669A), ikon: Icons.wb_cloudy_rounded),
  Kota(kode: 'JKT', nama: 'Jakarta', provinsi: 'DKI Jakarta', ketinggian: '8 mdpl',
      deskripsi: 'Kota pesisir yang padat dengan suhu tinggi sepanjang tahun dan hujan deras saat musim penghujan.',
      kondisi: 'Berawan', suhu: 32, lembap: 70, cerah: 5, berawan: 5, hujan: 3, badai: 1,
      warna: Color(0xFF0284C7), ikon: Icons.cloud_rounded),
  Kota(kode: 'BDO', nama: 'Bandung', provinsi: 'Jawa Barat', ketinggian: '768 mdpl',
      deskripsi: 'Dataran tinggi yang sejuk. Hujan ringan cukup sering turun, terutama menjelang malam.',
      kondisi: 'Hujan Ringan', suhu: 25, lembap: 82, cerah: 3, berawan: 4, hujan: 6, badai: 1,
      warna: Color(0xFF4F46E5), ikon: Icons.water_drop_rounded),
  Kota(kode: 'JOG', nama: 'Yogyakarta', provinsi: 'DI Yogyakarta', ketinggian: '114 mdpl',
      deskripsi: 'Cuaca cenderung cerah dengan udara hangat, nyaman untuk beraktivitas di luar ruangan.',
      kondisi: 'Cerah', suhu: 30, lembap: 68, cerah: 8, berawan: 3, hujan: 3, badai: 0,
      warna: Color(0xFFF59E0B), ikon: Icons.wb_sunny_rounded),
  Kota(kode: 'SUB', nama: 'Surabaya', provinsi: 'Jawa Timur', ketinggian: '5 mdpl',
      deskripsi: 'Kota pelabuhan yang panas dan kering dengan sinar matahari kuat hampir setiap hari.',
      kondisi: 'Cerah', suhu: 33, lembap: 66, cerah: 9, berawan: 3, hujan: 2, badai: 0,
      warna: Color(0xFFEA580C), ikon: Icons.wb_sunny_rounded),
  Kota(kode: 'KNO', nama: 'Medan', provinsi: 'Sumatra Utara', ketinggian: '25 mdpl',
      deskripsi: 'Sering diguyur hujan disertai petir pada sore hari, terutama saat pancaroba.',
      kondisi: 'Hujan Petir', suhu: 30, lembap: 78, cerah: 4, berawan: 3, hujan: 5, badai: 2,
      warna: Color(0xFF9333EA), ikon: Icons.thunderstorm_rounded),
  Kota(kode: 'UPG', nama: 'Makassar', provinsi: 'Sulawesi Selatan', ketinggian: '14 mdpl',
      deskripsi: 'Angin laut yang kencang membuat cuaca terasa lebih sejuk meski suhu cukup tinggi.',
      kondisi: 'Cerah Berawan', suhu: 32, lembap: 72, cerah: 7, berawan: 4, hujan: 3, badai: 0,
      warna: Color(0xFF14B8A6), ikon: Icons.wb_twilight_rounded),
  Kota(kode: 'DPS', nama: 'Denpasar', provinsi: 'Bali', ketinggian: '4 mdpl',
      deskripsi: 'Cuaca tropis yang bersahabat dengan langit cerah dan senja yang indah.',
      kondisi: 'Cerah', suhu: 31, lembap: 71, cerah: 8, berawan: 3, hujan: 3, badai: 0,
      warna: Color(0xFFE11D48), ikon: Icons.beach_access_rounded),
];

double get suhuRata =>
    daftarKota.fold<int>(0, (a, b) => a + b.suhu) / daftarKota.length;
double get lembapRata =>
    daftarKota.fold<int>(0, (a, b) => a + b.lembap) / daftarKota.length;

// ───────────────── Prakiraan (harian) ─────────────────
class PrakiraanItem {
  final String hari, mulai, selesai, kondisi, lokasi, detail;
  const PrakiraanItem(this.hari, this.mulai, this.selesai, this.kondisi, this.lokasi, this.detail);
}

const prakiraan = <PrakiraanItem>[
  PrakiraanItem('Senin', '06.00', '11.00', 'Cerah Berawan', 'Pontianak', '29–32° • Hujan 20%'),
  PrakiraanItem('Senin', '12.00', '18.00', 'Hujan Petir', 'Pontianak', '27–31° • Hujan 70%'),
  PrakiraanItem('Selasa', '06.00', '11.00', 'Cerah', 'Pontianak', '28–33° • Hujan 10%'),
  PrakiraanItem('Selasa', '12.00', '18.00', 'Berawan', 'Pontianak', '29–32° • Hujan 30%'),
  PrakiraanItem('Rabu', '06.00', '11.00', 'Berkabut', 'Pontianak', '26–29° • Hujan 20%'),
  PrakiraanItem('Rabu', '12.00', '18.00', 'Hujan Ringan', 'Pontianak', '27–30° • Hujan 60%'),
  PrakiraanItem('Kamis', '06.00', '12.00', 'Cerah Berawan', 'Pontianak', '28–33° • Hujan 25%'),
  PrakiraanItem('Jumat', '06.00', '12.00', 'Cerah', 'Pontianak', '28–34° • Hujan 10%'),
  PrakiraanItem('Jumat', '13.00', '18.00', 'Hujan Lebat', 'Pontianak', '27–31° • Hujan 80%'),
  PrakiraanItem('Sabtu', '07.00', '13.00', 'Cerah Berawan', 'Pontianak', '28–33° • Hujan 20%'),
];

class PrakiraanJam {
  final String jam, suhu;
  final IconData ikon;
  final Color warna;
  const PrakiraanJam(this.jam, this.suhu, this.ikon, this.warna);
}

const prakiraanCuaca = <PrakiraanJam>[
  PrakiraanJam('Sekarang', '31°', Icons.wb_cloudy_rounded, Color(0xFFF4A9C4)),
  PrakiraanJam('11.00', '33°', Icons.wb_sunny_rounded, Color(0xFFFFC857)),
  PrakiraanJam('13.00', '34°', Icons.wb_sunny_rounded, Color(0xFFFFC857)),
  PrakiraanJam('15.00', '30°', Icons.cloud_rounded, Color(0xFFB7A6D9)),
  PrakiraanJam('17.00', '27°', Icons.thunderstorm_rounded, Color(0xFF7C8DB5)),
];

// ───────────────── Pengingat ─────────────────
class Pengingat {
  final String judul, kategori, waktu;
  bool selesai;
  Pengingat(this.judul, this.kategori, this.waktu, {this.selesai = false});
}

final daftarPengingat = <Pengingat>[
  Pengingat('Bawa payung ke kampus', 'Hujan', 'Hari ini, 15.00'),
  Pengingat('Jemur pakaian sebelum siang', 'Rumah', 'Besok, 10.00'),
  Pengingat('Pakai tabir surya (UV tinggi)', 'Kesehatan', 'Besok, 08.00'),
  Pengingat('Cek peringatan dini sebelum berangkat', 'Perjalanan', '2 Nov 2026, 06.00'),
  Pengingat('Siapkan jas hujan untuk motor', 'Perjalanan', '4 Nov 2026, 07.00'),
  Pengingat('Isi botol minum (cuaca panas)', 'Kesehatan', '28 Okt 2026, 09.00', selesai: true),
  Pengingat('Cek prakiraan akhir pekan', 'Rencana', '27 Okt 2026, 20.00', selesai: true),
];

/// Dinaikkan setiap kali status pengingat berubah agar Beranda ikut ter-update.
final pengingatNotifier = ValueNotifier<int>(0);

// ───────────────── Panduan ─────────────────
class Panduan {
  final String judul, penulis, penerbit, sinopsis;
  final int tahun, halaman;
  final Color warna1, warna2;
  final IconData ikon;
  const Panduan(this.judul, this.penulis, this.penerbit, this.tahun, this.halaman,
      this.sinopsis, this.warna1, this.warna2, this.ikon);
}

const daftarPanduan = <Panduan>[
  Panduan('Membaca Awan', 'Dr. Laras Pertiwi', 'Nusantara Press', 2023, 220,
      'Mengenali jenis awan dan apa yang diisyaratkannya tentang cuaca beberapa jam ke depan.',
      Color(0xFFE0669A), Color(0xFFA23E6E), Icons.cloud_rounded),
  Panduan('Dasar-Dasar Meteorologi', 'Prof. Hendra Wijaya', 'Langit Media', 2021, 340,
      'Pengantar ilmu cuaca: tekanan udara, suhu, angin, dan pembentukan hujan.',
      Color(0xFF4F46E5), Color(0xFF312E81), Icons.science_rounded),
  Panduan('Musim dan Iklim Tropis', 'Sari Kusuma, M.Si', 'Nusantara Press', 2022, 280,
      'Memahami musim hujan, kemarau, dan pancaroba di wilayah tropis Indonesia.',
      Color(0xFF0284C7), Color(0xFF075985), Icons.public_rounded),
  Panduan('Siaga Hujan Lebat', 'Tim Mitigasi Bencana', 'Pustaka Siaga', 2024, 150,
      'Langkah praktis bersiap menghadapi hujan lebat, banjir, dan angin kencang.',
      Color(0xFFEA580C), Color(0xFF9A3412), Icons.umbrella_rounded),
  Panduan('Pelangi: Sains di Balik Warna', 'Bayu Anggoro', 'Langit Media', 2020, 190,
      'Menjelaskan bagaimana cahaya dan butir air membentuk pelangi.',
      Color(0xFF9333EA), Color(0xFF581C87), Icons.looks_rounded),
  Panduan('Angin, Gelombang, dan Pelayaran', 'Kapten Rudi Hartono', 'Samudra Buku', 2019, 260,
      'Membaca arah angin dan tinggi gelombang untuk keselamatan berlayar.',
      Color(0xFF14B8A6), Color(0xFF115E59), Icons.air_rounded),
  Panduan('Fotografi Langit dan Senja', 'Nadia Paramitha', 'Lensa Kita', 2022, 175,
      'Tips memotret senja, awan, dan petir dengan kamera ponsel maupun kamera profesional.',
      Color(0xFFF59E0B), Color(0xFF92400E), Icons.wb_twilight_rounded),
  Panduan('Cuaca dan Kesehatan Harian', 'dr. Maya Anggraini', 'Sehat Press', 2023, 210,
      'Menjaga kesehatan saat panas ekstrem, hujan, dan perubahan cuaca mendadak.',
      Color(0xFFE11D48), Color(0xFF881337), Icons.favorite_rounded),
];

// ───────────────── Artikel ─────────────────
class Artikel {
  final String judul, penulis, kategori, abstrak;
  final int tahun;
  const Artikel(this.judul, this.penulis, this.tahun, this.kategori, this.abstrak);
}

const daftarArtikel = <Artikel>[
  Artikel('Pola Hujan Sore di Wilayah Khatulistiwa', 'A. Pratama, S. Wulandari', 2024, 'Iklim',
      'Artikel ini membahas mengapa hujan konvektif cenderung turun pada sore hari di daerah khatulistiwa dan kaitannya dengan pemanasan permukaan.'),
  Artikel('Akurasi Prakiraan Cuaca 3 Hari ke Depan', 'R. Hidayat, D. Lestari', 2023, 'Prakiraan',
      'Evaluasi akurasi prakiraan suhu dan curah hujan tiga hari ke depan di beberapa kota besar Indonesia.'),
  Artikel('Mitigasi Banjir Musiman di Kawasan Perkotaan', 'B. Santoso, N. Aulia', 2022, 'Bencana',
      'Kajian strategi mitigasi banjir mulai dari sistem drainase hingga peringatan dini berbasis aplikasi.'),
  Artikel('Pengaruh Musim Terhadap Masa Tanam Padi', 'F. Nugroho, M. Rizky', 2024, 'Pertanian',
      'Penelitian hubungan antara curah hujan bulanan dan waktu tanam optimal padi sawah.'),
  Artikel('Gelombang Panas dan Risiko Dehidrasi', 'T. Anggraini, K. Putra', 2023, 'Kesehatan',
      'Tinjauan dampak suhu ekstrem terhadap kesehatan serta langkah pencegahan sederhana.'),
  Artikel('Pemanfaatan Aplikasi Mobile untuk Informasi Cuaca', 'L. Marlina, H. Setiawan', 2022, 'Teknologi',
      'Pembahasan fitur aplikasi cuaca mobile yang paling dibutuhkan pengguna dan rancangan antarmukanya.'),
  Artikel('Perubahan Pola Musim dalam Dua Dekade', 'E. Kurniawan, J. Maharani', 2025, 'Iklim',
      'Analisis pergeseran awal musim hujan dan kemarau berdasarkan data pengamatan dua puluh tahun.'),
  Artikel('Sistem Peringatan Dini Petir Berbasis Sensor', 'C. Wijaya, P. Sari', 2024, 'Teknologi',
      'Rancangan sistem peringatan dini petir menggunakan sensor medan listrik dan notifikasi ponsel.'),
];

// ───────────────── Peringatan ─────────────────
class Peringatan {
  final String judul, tanggal, kategori, isi;
  const Peringatan(this.judul, this.tanggal, this.kategori, this.isi);
}

const daftarPeringatan = <Peringatan>[
  Peringatan('Hujan Lebat Disertai Petir Sore Ini', '30 Okt 2026', 'Hujan',
      'Hujan lebat disertai petir berpotensi terjadi pada pukul 15.00–18.00 WIB. Hindari berteduh di bawah pohon dan siapkan payung atau jas hujan.'),
  Peringatan('Suhu Panas Terik Hingga 34°C', '29 Okt 2026', 'Suhu',
      'Suhu siang hari diperkirakan mencapai 34°C. Perbanyak minum air putih, gunakan tabir surya, dan batasi aktivitas di luar ruangan pukul 11.00–14.00.'),
  Peringatan('Angin Kencang di Wilayah Pesisir', '28 Okt 2026', 'Angin',
      'Kecepatan angin dapat mencapai 40 km/jam. Nelayan dan pengguna perahu kecil diimbau waspada terhadap gelombang tinggi.'),
  Peringatan('Pembaruan Prakiraan 6 Hari', '27 Okt 2026', 'Info',
      'Data prakiraan Senin hingga Sabtu telah diperbarui. Buka menu Prakiraan untuk melihat detailnya.'),
  Peringatan('Kabut Pagi Mengurangi Jarak Pandang', '25 Okt 2026', 'Info',
      'Kabut tipis berpotensi muncul pada pukul 05.00–07.00. Nyalakan lampu kendaraan dan kurangi kecepatan.'),
  Peringatan('Potensi Hujan Ringan Akhir Pekan', '24 Okt 2026', 'Hujan',
      'Hujan ringan diperkirakan turun di sebagian wilayah pada akhir pekan. Atur ulang rencana kegiatan luar ruangan.'),
];

Color warnaKategori(String k) {
  switch (k) {
    case 'Hujan':
      return const Color(0xFF0284C7);
    case 'Suhu':
      return const Color(0xFFEA580C);
    case 'Angin':
      return const Color(0xFF9333EA);
    default:
      return const Color(0xFFE0669A);
  }
}

// ───────────────── Notifikasi ─────────────────
class Notifikasi {
  final String judul, isi, waktu;
  final IconData ikon;
  final Color warna;
  bool dibaca;
  Notifikasi(this.judul, this.isi, this.waktu, this.ikon, this.warna, {this.dibaca = false});
}

final daftarNotifikasi = <Notifikasi>[
  Notifikasi('Peringatan dini hujan lebat', 'Hujan lebat disertai petir diperkirakan sore ini di Pontianak.', '5 menit lalu', Icons.thunderstorm_rounded, AppWarna.merah),
  Notifikasi('Pengingat: bawa payung', 'Jangan lupa bawa payung sebelum berangkat.', '30 menit lalu', Icons.umbrella_rounded, AppWarna.biru),
  Notifikasi('Suhu panas terdeteksi', 'Suhu siang ini mencapai 34°C, perbanyak minum air.', '3 jam lalu', Icons.thermostat_rounded, AppWarna.amber),
  Notifikasi('Prakiraan diperbarui', 'Prakiraan 6 hari ke depan sudah diperbarui.', 'Kemarin', Icons.update_rounded, AppWarna.ungu, dibaca: true),
  Notifikasi('Kota favorit ditambahkan', 'Bandung berhasil ditambahkan ke daftar kota.', 'Kemarin', Icons.favorite_rounded, AppWarna.hijau, dibaca: true),
  Notifikasi('Pesan baru dari dosen', 'Pak Hermanto mengirim pesan tentang UTS Project.', '2 hari lalu', Icons.chat_rounded, AppWarna.teal, dibaca: true),
];

// ───────────────── Aktivitas ─────────────────
class Aktivitas {
  final String judul, deskripsi, waktu;
  final IconData ikon;
  final Color warna;
  const Aktivitas(this.judul, this.deskripsi, this.waktu, this.ikon, this.warna);
}

const daftarAktivitas = <Aktivitas>[
  Aktivitas('Mengecek cuaca Pontianak', '31°C • Cerah berawan', 'Hari ini, 09.15', Icons.wb_cloudy_rounded, AppWarna.teal),
  Aktivitas('Menyetel pengingat', 'Bawa payung • 15.00', 'Hari ini, 08.02', Icons.alarm_rounded, AppWarna.amber),
  Aktivitas('Membaca peringatan dini', 'Hujan lebat sore hari', 'Kemarin, 19.40', Icons.warning_amber_rounded, AppWarna.merah),
  Aktivitas('Melihat riwayat cuaca', '14 hari terakhir • Bandung', 'Kemarin, 15.20', Icons.history_rounded, AppWarna.biru),
  Aktivitas('Membuka panduan', 'Membaca Awan', '27 Okt, 20.10', Icons.auto_stories_rounded, AppWarna.ungu),
  Aktivitas('Mengirim pesan', 'Grup Pemburu Senja', '27 Okt, 16.45', Icons.chat_rounded, AppWarna.teal),
  Aktivitas('Menambah kota favorit', 'Denpasar', '26 Okt, 08.00', Icons.favorite_rounded, AppWarna.merah),
];

// ───────────────── Pesan ─────────────────
class Kontak {
  final String nama, pesanTerakhir, waktu;
  final int belumDibaca;
  final Color warna;
  const Kontak(this.nama, this.pesanTerakhir, this.waktu, this.belumDibaca, this.warna);
}

const daftarKontak = <Kontak>[
  Kontak('Pusat Info Cuaca', 'Hujan lebat berpotensi terjadi sore ini.', '09.41', 2, AppWarna.biru),
  Kontak('Grup Pemburu Senja', 'Rina: Senja hari ini bagus banget!', '09.10', 5, AppWarna.ungu),
  Kontak('Sari Wulandari', 'Oke, nanti kita jalan kalau sudah tidak hujan.', 'Kemarin', 0, AppWarna.teal),
  Kontak('Hermanto, S.Kom, M.Kom', 'Jangan lupa kumpulkan UTS sebelum deadline ya.', 'Kemarin', 0, AppWarna.amber),
  Kontak('Admin Langit Kita', 'Fitur kota favorit akan segera hadir.', 'Sen', 0, AppWarna.merah),
  Kontak('Dimas Saputra', 'Makasih ya, payungnya kemarin!', 'Min', 0, AppWarna.hijau),
];

class Pesan {
  final String teks, waktu;
  final bool saya;
  const Pesan(this.teks, this.saya, this.waktu);
}
