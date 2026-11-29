import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../data/dummy_data.dart';
import '../widgets/common.dart';

class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  @override
  Widget build(BuildContext context) {
    final belum = daftarNotifikasi.where((n) => !n.dibaca).length;
    return PageScaffold(
      title: 'Notifikasi',
      subtitle: '$belum belum dibaca',
      actions: [
        IconButton(
          tooltip: 'Tandai semua dibaca',
          onPressed: () => setState(() {
            for (final n in daftarNotifikasi) {
              n.dibaca = true;
            }
          }),
          icon: const Icon(Icons.done_all_rounded, color: Colors.white),
        ),
      ],
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: daftarNotifikasi.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final n = daftarNotifikasi[i];
          return AppCard(
            color: n.dibaca ? Colors.white : AppColors.primary.withValues(alpha: 0.05),
            onTap: () => setState(() => n.dibaca = true),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconBox(n.ikon, n.warna),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Expanded(
                          child: Text(n.judul,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, fontSize: 14)),
                        ),
                        if (!n.dibaca)
                          Container(
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                                color: AppColors.accent, shape: BoxShape.circle),
                          ),
                      ]),
                      const SizedBox(height: 3),
                      Text(n.isi,
                          style: const TextStyle(
                              color: AppColors.textSoft, fontSize: 12, height: 1.4)),
                      const SizedBox(height: 6),
                      Text(n.waktu,
                          style: const TextStyle(
                              color: AppColors.textSoft, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
