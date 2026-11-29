import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

class SuhuPage extends StatelessWidget {
  const SuhuPage({super.key});

  Color _warna(int suhu) {
    if (suhu >= 33) return AppColors.danger;
    if (suhu >= 30) return const Color(0xFFD99A00);
    return AppColors.info;
  }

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
                            color: _warna(k.suhu).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text('${k.suhu}°',
                              style: TextStyle(
                                  color: _warna(k.suhu),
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
                        color: _warna(k.suhu),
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
}
