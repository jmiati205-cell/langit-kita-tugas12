import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

class KotaPage extends StatelessWidget {
  const KotaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'Kota',
      subtitle: '${daftarKota.length} kota • rata-rata ${suhuRata.toStringAsFixed(1)}°C',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: daftarKota.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final kota = daftarKota[i];
          return AppCard(
            onTap: () => goTo(context, KotaDetailPage(kota: kota)),
            child: Row(
              children: [
                IconBox(kota.ikon, kota.warna, size: 52),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(kota.kode,
                          style: TextStyle(
                              color: kota.warna,
                              fontSize: 11,
                              fontWeight: FontWeight.w700)),
                      Text(kota.nama,
                          style: const TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text('${kota.provinsi} • ${kota.kondisi}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: AppColors.textSoft, fontSize: 12)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Pill('${kota.suhu}°C', kota.warna),
              ],
            ),
          );
        },
      ),
    );
  }
}

class KotaDetailPage extends StatelessWidget {
  final Kota kota;
  const KotaDetailPage({super.key, required this.kota});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: kota.nama,
      subtitle: kota.provinsi,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppCard(
            child: Column(
              children: [
                Row(children: [
                  IconBox(kota.ikon, kota.warna, size: 60),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text('${kota.nama} • ${kota.suhu}°C',
                        style: const TextStyle(
                            fontWeight: FontWeight.w800, fontSize: 17)),
                  ),
                ]),
                const Divider(height: 28, color: AppColors.border),
                InfoRow(Icons.tag_rounded, 'Kode', kota.kode),
                InfoRow(Icons.thermostat_rounded, 'Suhu', '${kota.suhu}°C'),
                InfoRow(Icons.water_drop_rounded, 'Kelembapan', '${kota.lembap}%'),
                InfoRow(Icons.map_rounded, 'Provinsi', kota.provinsi),
                InfoRow(Icons.terrain_rounded, 'Ketinggian', kota.ketinggian),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const SectionTitle('Tentang Cuaca Kota'),
          AppCard(
            child: Text(kota.deskripsi,
                style: const TextStyle(height: 1.6, fontSize: 13)),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _Box('Kondisi', kota.kondisi, kota.warna)),
              const SizedBox(width: 12),
              Expanded(
                child: _Box('Hari Cerah',
                    '${kota.persenCerah.toStringAsFixed(0)}%', const Color(0xFFD99A00)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Box extends StatelessWidget {
  final String label, value;
  final Color color;
  const _Box(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          FittedBox(
            child: Text(value,
                style: TextStyle(
                    color: color, fontSize: 18, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(color: AppColors.textSoft, fontSize: 12)),
        ],
      ),
    );
  }
}
