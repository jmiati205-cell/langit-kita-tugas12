import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/user_data.dart';
import '../widgets/common.dart';

/// Biodata Aplikasi / Tentang
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Biodata Aplikasi',
      subtitle: 'Tentang $namaApp',
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                  color: AppColors.accent, shape: BoxShape.circle),
              child: const ProfilePhoto(size: 130),
            ),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text(namaLengkap,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Data Mahasiswa'),
          const AppCard(
            child: Column(
              children: [
                InfoRow(Icons.person_rounded, 'Nama Lengkap', namaLengkap),
                InfoRow(Icons.badge_rounded, 'NIM', nimUser),
                InfoRow(Icons.school_rounded, 'Prodi / Kelas', '$prodiUser / $kelasUser'),
                InfoRow(Icons.email_rounded, 'Email', emailUser),
                InfoRow(Icons.phone_rounded, 'No. HP', hpUser),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Informasi Aplikasi'),
          AppCard(
            child: Column(
              children: [
                const Row(children: [
                  AppLogo(size: 56),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(namaApp,
                            style: TextStyle(
                                fontWeight: FontWeight.w800, fontSize: 17)),
                        Text('Aplikasi Cuaca • $versiApp',
                            style: TextStyle(
                                color: AppColors.textSoft, fontSize: 12)),
                      ],
                    ),
                  ),
                ]),
                const Divider(height: 28, color: AppColors.border),
                const InfoRow(Icons.menu_book_rounded, 'Mata Kuliah', mataKuliahUjian),
                const InfoRow(Icons.person_pin_rounded, 'Dosen Pengampu', dosenPengampu),
                const InfoRow(Icons.event_rounded, 'Tahun Akademik', tahunAkademik),
                const InfoRow(Icons.flutter_dash, 'Framework', 'Flutter'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Tema Warna'),
          const Row(
            children: [
              _Swatch('Primary', AppColors.primary, '#E0669A'),
              SizedBox(width: 10),
              _Swatch('Secondary', AppColors.secondary, '#A23E6E'),
              SizedBox(width: 10),
              _Swatch('Accent', AppColors.accent, '#FFC857'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  final String nama, hex;
  final Color color;
  const _Swatch(this.nama, this.color, this.hex);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 56,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(16)),
          ),
          const SizedBox(height: 6),
          Text(nama,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
          Text(hex,
              style: const TextStyle(color: AppColors.textSoft, fontSize: 11)),
        ],
      ),
    );
  }
}
