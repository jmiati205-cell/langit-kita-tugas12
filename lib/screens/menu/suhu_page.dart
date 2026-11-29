import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

Color _warnaSuhu(int suhu) {
  if (suhu >= 33) return AppColors.danger;
  if (suhu >= 30) return const Color(0xFFD99A00);
  return AppColors.info;
}

/// Menu Suhu (padanan "Nilai"): ringkasan, GRAFIK BATANG, dan bar per kota.
class SuhuPage extends StatefulWidget {
  const SuhuPage({super.key});

  @override
  State<SuhuPage> createState() => _SuhuPageState();
}

class _SuhuPageState extends State<SuhuPage> {
  bool _tampilSuhu = true; // true = grafik suhu, false = grafik kelembapan

  @override
  Widget build(BuildContext context) {
    final rata = suhuRata;
    final terpanas = daftarKota.reduce((a, b) => a.suhu >= b.suhu ? a : b);
    return PageScaffold(
      title: 'Suhu',
      subtitle: 'Suhu terkini tiap kota',
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 96,
                        height: 96,
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: rata / 40),
                          duration: const Duration(milliseconds: 1200),
                          curve: Curves.easeOutCubic,
                          builder: (_, v, __) => CircularProgressIndicator(
                            value: v,
                            strokeWidth: 9,
                            strokeCap: StrokeCap.round,
                            backgroundColor: AppColors.border,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('${rata.toStringAsFixed(1)}°',
                              style: const TextStyle(
                                  fontSize: 21, fontWeight: FontWeight.w800)),
                          const Text('Rata-rata',
                              style: TextStyle(
                                  fontSize: 10, color: AppColors.textSoft)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Terpanas: ${terpanas.nama} ${terpanas.suhu}°C',
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text(
                          'Dari ${daftarKota.length} kota • Lembap rata-rata ${lembapRata.round()}%',
                          style: const TextStyle(
                              color: AppColors.textSoft, fontSize: 12)),
                      const SizedBox(height: 8),
                      const Pill('Cuaca: Hangat & Lembap', AppColors.primary),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Grafik Antar Kota'),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _pilihan('Suhu (°C)', true),
                    const SizedBox(width: 8),
                    _pilihan('Kelembapan (%)', false),
                  ],
                ),
                const SizedBox(height: 16),
                _GrafikBatang(tampilSuhu: _tampilSuhu),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const SectionTitle('Suhu per Kota'),
          ...daftarKota.map(
            (k) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(k.nama,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                        ),
                        Container(
                          width: 52,
                          height: 38,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _warnaSuhu(k.suhu).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('${k.suhu}°',
                              style: TextStyle(
                                  color: _warnaSuhu(k.suhu),
                                  fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: LinearProgressIndicator(
                        value: k.suhu / 40,
                        minHeight: 8,
                        backgroundColor: AppColors.border,
                        color: _warnaSuhu(k.suhu),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('${k.kondisi} • Lembap ${k.lembap}%',
                        style: const TextStyle(
                            color: AppColors.textSoft, fontSize: 11)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pilihan(String label, bool untukSuhu) {
    final aktif = _tampilSuhu == untukSuhu;
    return ChoiceChip(
      label: Text(label),
      selected: aktif,
      showCheckmark: false,
      onSelected: (_) => setState(() => _tampilSuhu = untukSuhu),
      selectedColor: AppColors.primary,
      backgroundColor: Colors.white,
      side: const BorderSide(color: AppColors.border),
      labelStyle: TextStyle(
          color: aktif ? Colors.white : AppColors.text,
          fontSize: 12,
          fontWeight: FontWeight.w600),
    );
  }
}

/// Grafik batang vertikal untuk 8 kota (dibuat dari widget dasar Flutter,
/// tanpa package tambahan). Tinggi batang beranimasi saat data berganti.
class _GrafikBatang extends StatelessWidget {
  final bool tampilSuhu;
  const _GrafikBatang({required this.tampilSuhu});

  static const double _tinggiBatang = 150;
  static const double _tinggiLabel = 22; // area kode kota di bawah batang
  static const double _ruangAtas = 24; // ruang untuk angka di atas batang

  @override
  Widget build(BuildContext context) {
    final nilai = daftarKota
        .map((k) => (tampilSuhu ? k.suhu : k.lembap).toDouble())
        .toList();
    final maks = tampilSuhu ? 40.0 : 100.0;
    final rata = nilai.reduce((a, b) => a + b) / nilai.length;
    final satuan = tampilSuhu ? '°' : '%';

    return SizedBox(
      height: _tinggiBatang + _tinggiLabel + _ruangAtas,
      child: Stack(
        children: [
          // garis bantu 25% / 50% / 75% / 100%
          for (final f in [0.25, 0.5, 0.75, 1.0])
            Positioned(
              left: 0,
              right: 0,
              bottom: _tinggiLabel + _tinggiBatang * f,
              child: Container(height: 1, color: AppColors.border),
            ),
          // garis rata-rata
          Positioned(
            left: 0,
            right: 0,
            bottom: _tinggiLabel + _tinggiBatang * (rata / maks),
            child: Container(height: 1.5, color: const Color(0xFFD99A00)),
          ),
          Positioned(
            right: 0,
            bottom: _tinggiLabel + _tinggiBatang * (rata / maks) + 3,
            child: Text('Rata-rata ${rata.toStringAsFixed(1)}$satuan',
                style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFFB07A00),
                    fontWeight: FontWeight.w700)),
          ),
          // batang
          Positioned.fill(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(daftarKota.length, (i) {
                final k = daftarKota[i];
                final warna = tampilSuhu ? _warnaSuhu(k.suhu) : AppColors.info;
                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text('${nilai[i].round()}',
                          style: const TextStyle(
                              fontSize: 10, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: nilai[i] / maks),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeOutCubic,
                        builder: (_, v, __) => Container(
                          width: 22,
                          height: _tinggiBatang * v,
                          decoration: BoxDecoration(
                            color: warna,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8)),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: _tinggiLabel,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Text(k.kode,
                              style: const TextStyle(
                                  fontSize: 10, color: AppColors.textSoft)),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
