import 'package:flutter/material.dart';
import 'menu/kota_page.dart';
import 'menu/suhu_page.dart';
import 'menu/panduan_page.dart';
import 'menu/artikel_page.dart';
import 'menu/prakiraan_page.dart';
import 'menu/pengingat_page.dart';
import 'menu/riwayat_page.dart';
import 'menu/peringatan_page.dart';

class MenuUtama {
  final String label, deskripsi;
  final IconData ikon;
  final Color warna;
  final Widget Function() halaman;
  const MenuUtama(this.label, this.deskripsi, this.ikon, this.warna, this.halaman);
}

/// 8 menu utama (dipakai Beranda & Lihat Semua)
final menuUtama = <MenuUtama>[
  MenuUtama('Kota', 'Daftar kota & kondisi cuaca', Icons.location_city_rounded,
      const Color(0xFFE0669A), () => const KotaPage()),
  MenuUtama('Suhu', 'Suhu terkini tiap kota', Icons.thermostat_rounded,
      const Color(0xFFEA580C), () => const SuhuPage()),
  MenuUtama('Panduan', 'Panduan membaca & memahami cuaca', Icons.auto_stories_rounded,
      const Color(0xFF4F46E5), () => const PanduanPage()),
  MenuUtama('Artikel', 'Artikel cuaca dan iklim', Icons.article_rounded,
      const Color(0xFF0284C7), () => const ArtikelPage()),
  MenuUtama('Prakiraan', 'Prakiraan cuaca Senin–Sabtu', Icons.calendar_month_rounded,
      const Color(0xFF9333EA), () => const PrakiraanPage()),
  MenuUtama('Pengingat', 'Pengingat bawa payung & lainnya', Icons.alarm_rounded,
      const Color(0xFFD97706), () => const PengingatPage()),
  MenuUtama('Riwayat', 'Riwayat cuaca 14 hari terakhir', Icons.history_rounded,
      const Color(0xFF14B8A6), () => const RiwayatPage()),
  MenuUtama('Peringatan', 'Peringatan dini cuaca', Icons.warning_amber_rounded,
      const Color(0xFFE11D48), () => const PeringatanPage()),
];
