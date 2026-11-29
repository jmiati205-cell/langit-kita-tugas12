import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';

/// Widget tambahan Beranda: cuaca hari ini (data dummy)
class CuacaCard extends StatelessWidget {
  const CuacaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFE3EC), Color(0xFFFFF3D6)],
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(children: [
                      Icon(Icons.location_on_rounded,
                          size: 15, color: AppColors.primary),
                      SizedBox(width: 4),
                      Text('Pontianak, Kalbar',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600)),
                    ]),
                    const SizedBox(height: 6),
                    const Text('31°C',
                        style: TextStyle(
                            fontSize: 46,
                            fontWeight: FontWeight.w800,
                            height: 1.1)),
                    const Text('Cerah Berawan',
                        style: TextStyle(
                            color: AppColors.textSoft, fontSize: 13)),
                  ],
                ),
              ),
              const SizedBox(
                width: 92,
                height: 80,
                child: Stack(
                  children: [
                    Positioned(
                        top: 0,
                        right: 4,
                        child: Icon(Icons.wb_sunny_rounded,
                            size: 56, color: AppColors.accent)),
                    Positioned(
                        bottom: 0,
                        left: 0,
                        child: Icon(Icons.cloud_rounded,
                            size: 64, color: Color(0xFFF4A9C4))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Info(Icons.water_drop_rounded, '74%', 'Lembap'),
              _Info(Icons.air_rounded, '12 km/j', 'Angin'),
              _Info(Icons.thermostat_rounded, '36°', 'Terasa'),
              _Info(Icons.light_mode_rounded, '8', 'Indeks UV'),
            ],
          ),
          const Divider(height: 28, color: AppColors.border),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: prakiraanCuaca
                .map((p) => Column(
                      children: [
                        Text(p.jam,
                            style: const TextStyle(
                                fontSize: 10, color: AppColors.textSoft)),
                        const SizedBox(height: 6),
                        Icon(p.ikon, color: p.warna, size: 26),
                        const SizedBox(height: 6),
                        Text(p.suhu,
                            style: const TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w700)),
                      ],
                    ))
                .toList(),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(children: [
              Icon(Icons.umbrella_rounded, size: 18, color: AppColors.primary),
              SizedBox(width: 8),
              Expanded(
                child: Text('Sore berpotensi hujan, bawa payung ke kampus ya!',
                    style: TextStyle(fontSize: 12)),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final IconData ikon;
  final String nilai, label;
  const _Info(this.ikon, this.nilai, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(ikon, size: 20, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(nilai,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
        Text(label,
            style: const TextStyle(color: AppColors.textSoft, fontSize: 10)),
      ],
    );
  }
}
