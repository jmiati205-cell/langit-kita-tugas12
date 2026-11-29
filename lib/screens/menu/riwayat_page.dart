import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../data/dummy_data.dart';
import '../../widgets/common.dart';

const _cerah = Color(0xFFF2A900);
const _berawan = Color(0xFFB7A6D9);
const _hujan = AppColors.info;
const _badai = AppColors.danger;

/// Riwayat cuaca 14 hari terakhir per kota
class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cerah = daftarKota.fold(0, (a, b) => a + b.cerah);
    final total = daftarKota.fold(0, (a, b) => a + b.totalHari);
    final persen = cerah / total * 100;

    return PageScaffold(
      title: 'Riwayat',
      subtitle: 'Cuaca 14 hari terakhir',
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: accentGradient,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${persen.toStringAsFixed(1)}%',
                        style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            color: AppColors.secondary)),
                    const Text('Hari cerah keseluruhan',
                        style: TextStyle(
                            color: AppColors.secondary, fontSize: 12)),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.wb_sunny_rounded,
                    size: 56, color: AppColors.secondary),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _Legend('Cerah', _cerah),
              _Legend('Berawan', _berawan),
              _Legend('Hujan', _hujan),
              _Legend('Badai', _badai),
            ],
          ),
          const SizedBox(height: 18),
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
                        Text('${k.persenCerah.toStringAsFixed(0)}% cerah',
                            style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                                color: AppColors.textSoft)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: SizedBox(
                        height: 8,
                        child: Row(
                          children: [
                            if (k.cerah > 0)
                              Expanded(flex: k.cerah, child: Container(color: _cerah)),
                            if (k.berawan > 0)
                              Expanded(flex: k.berawan, child: Container(color: _berawan)),
                            if (k.hujan > 0)
                              Expanded(flex: k.hujan, child: Container(color: _hujan)),
                            if (k.badai > 0)
                              Expanded(flex: k.badai, child: Container(color: _badai)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _Count('Cerah', k.cerah, _cerah),
                        _Count('Berawan', k.berawan, _berawan),
                        _Count('Hujan', k.hujan, _hujan),
                        _Count('Badai', k.badai, _badai),
                      ],
                    ),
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

class _Legend extends StatelessWidget {
  final String label;
  final Color color;
  const _Legend(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _Count extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _Count(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$value',
            style: TextStyle(
                color: color, fontWeight: FontWeight.w800, fontSize: 16)),
        Text(label,
            style: const TextStyle(color: AppColors.textSoft, fontSize: 11)),
      ],
    );
  }
}
