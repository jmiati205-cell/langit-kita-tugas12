import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../data/user_data.dart';
import '../widgets/common.dart';
import '../widgets/cuaca_card.dart';
import '../widgets/prakiraan_card.dart';
import 'menu/peringatan_page.dart';
import 'menu/pengingat_page.dart';
import 'menu_registry.dart';
import 'notifikasi_page.dart';
import 'semua_menu_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  String get _sapaan {
    final h = DateTime.now().hour;
    if (h < 11) return 'Selamat pagi';
    if (h < 15) return 'Selamat siang';
    if (h < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  @override
  Widget build(BuildContext context) {
    final idx = DateTime.now().weekday - 1;
    final hariIni = idx < 6 ? hariList[idx] : 'Minggu';
    final prakiraanHariIni = prakiraan.where((j) => j.hari == hariIni).toList();

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _Header(sapaan: _sapaan),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CuacaCard(),
              const SizedBox(height: 26),
              SectionTitle('Menu Cuaca',
                  action: 'Lihat semua',
                  onAction: () => goTo(context, const SemuaMenuPage())),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 14,
                crossAxisSpacing: 8,
                childAspectRatio: 0.8,
                children: menuUtama
                    .map((m) => InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => goTo(context, m.halaman()),
                          child: Column(
                            children: [
                              IconBox(m.ikon, m.warna, size: 56),
                              const SizedBox(height: 8),
                              Text(m.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontSize: 11, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 26),
              SectionTitle('Prakiraan Hari Ini • $hariIni'),
              if (prakiraanHariIni.isEmpty)
                AppCard(
                  child: Row(children: const [
                    Icon(Icons.weekend_rounded, color: AppColors.accent),
                    SizedBox(width: 12),
                    Expanded(
                        child: Text('Hari ini tidak ada data prakiraan. Nikmati harimu!',
                            style: TextStyle(fontSize: 13))),
                  ]),
                )
              else
                ...prakiraanHariIni.map((j) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: PrakiraanCard(j),
                    )),
              const SizedBox(height: 14),
              SectionTitle('Pengingat Terdekat',
                  action: 'Semua',
                  onAction: () => goTo(context, const PengingatPage())),
              ValueListenableBuilder<int>(
                valueListenable: pengingatNotifier,
                builder: (_, __, ___) {
                  final belum =
                      daftarPengingat.where((t) => !t.selesai).take(2).toList();
                  if (belum.isEmpty) {
                    return const AppCard(
                        child: Text('Semua pengingat sudah selesai 🎉'));
                  }
                  return Column(
                    children: belum
                        .map((t) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: AppCard(
                                onTap: () => goTo(context, const PengingatPage()),
                                child: Row(children: [
                                  const IconBox(Icons.alarm_rounded,
                                      AppColors.danger),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(t.judul,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w700,
                                                fontSize: 13)),
                                        Text(t.waktu,
                                            style: const TextStyle(
                                                color: AppColors.danger,
                                                fontSize: 11)),
                                      ],
                                    ),
                                  ),
                                ]),
                              ),
                            ))
                        .toList(),
                  );
                },
              ),
              const SizedBox(height: 14),
              SectionTitle('Peringatan Terbaru',
                  action: 'Semua',
                  onAction: () => goTo(context, const PeringatanPage())),
              AppCard(
                onTap: () => goTo(context,
                    PeringatanDetailPage(p: daftarPeringatan.first)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Pill(daftarPeringatan.first.kategori,
                        warnaKategori(daftarPeringatan.first.kategori)),
                    const SizedBox(height: 8),
                    Text(daftarPeringatan.first.judul,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(daftarPeringatan.first.tanggal,
                        style: const TextStyle(
                            color: AppColors.textSoft, fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: accentGradient,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.wb_sunny_rounded,
                        size: 40, color: AppColors.secondary),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tetap Semangat!',
                              style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                  color: AppColors.secondary)),
                          SizedBox(height: 2),
                          Text('Setelah hujan, selalu ada pelangi. Terus melangkah!',
                              style: TextStyle(
                                  fontSize: 12, color: AppColors.secondary)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final String sapaan;
  const _Header({required this.sapaan});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, MediaQuery.of(context).padding.top + 14, 20, 26),
      decoration: const BoxDecoration(
        gradient: headerGradient,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppLogo(size: 42),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(namaApp,
                        style: TextStyle(
                            color: AppColors.accent,
                            fontWeight: FontWeight.w800,
                            fontSize: 15)),
                    Text('Cuaca & Info Harian',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 11)),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => goTo(context, const NotifikasiPage()),
                icon: const Badge(
                  label: Text('3'),
                  backgroundColor: AppColors.accent,
                  textColor: AppColors.secondary,
                  child: Icon(Icons.notifications_none_rounded,
                      color: Colors.white, size: 28),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text('$sapaan,',
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75), fontSize: 14)),
          Text('$namaUser 👋',
              style: const TextStyle(
                  color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('RINGKASAN CUACA',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 10,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w700)),
                    const Text('Pancaroba • $tahunAkademik',
                        style: TextStyle(color: Colors.white, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _Stat('${daftarKota.length}', 'Kota'),
                    _Stat('${suhuRata.toStringAsFixed(1)}°', 'Suhu'),
                    _Stat('${lembapRata.round()}%', 'Lembap'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  color: AppColors.accent,
                  fontSize: 24,
                  fontWeight: FontWeight.w800)),
          Text(label,
              style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.75), fontSize: 11)),
        ],
      ),
    );
  }
}
